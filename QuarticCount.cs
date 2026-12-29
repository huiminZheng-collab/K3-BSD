// F_(3^n). Nonzero elements are exponents of a primitive root and zero is -1.
using System;
using System.Runtime.CompilerServices;
using System.Threading.Tasks;
public class QuarticCount {
    int q, m, modulus;
    int[] zech;
    int[][] lookup;
    int plus(int a,int b) {
        int r=0;
        for(int k=1;k<q;k*=3) {
            r+=k*((a+b)%3);
            a/=3; b/=3;
        }
        return r;
    }
    public QuarticCount(int degree) {
        q=1;
        for(int i=0;i<degree;i++) q*=3;
        m=q-1;
        int[] pow=new int[m], log=new int[q];
        zech=new int[2*m];
        // First relation X^n=P(X) giving a single cycle on nonzero residues.
        for(int rel=1;rel<q;rel++){
            if(rel%3==0) continue;
            int[] carry={0,rel,plus(rel,rel)};
            Array.Fill(log,-1);
            int x=1,i=0;
            while(i<m && x!=0 && log[x]<0) {
                pow[i]=x;log[x]=i++;
                int u=3*x;
                x=(u<q)?u:plus(u%q,carry[u/q]);
            }
            if(i!=m || x!=1) continue;
            modulus=rel;
            for(int j=0;j<m;j++) zech[j]=zech[j+m]=log[plus(1,pow[j])];
            return;
        }
        throw new Exception("No primitive relation");
    }
    [MethodImpl(MethodImplOptions.AggressiveInlining)]
    int Add(int a,int b) {
        if(a<0) return b;
        if(b<0) return a;
        int s=zech[m+b-a];
        if(s<0)return -1;
        s+=a;return s>=m?s-m:s;
    }
    int Shift(int a,int b) {return a<0?-1:(a+b+10*m)%m;}
    int Neg(int a) {return Shift(a,m/2);}
    int RootNumber(int a,int b,int c) {
        if(a<0) {
            if(b<0)return 1;
            int i=b%2;
            return lookup[i+1][Shift(c,-3*((b-i)/2))+1];
        }
        int d=Shift(b,-a);
        if(d>=0)c=Add(c,Add(3*d%m,Neg((d+b)%m)));
        return lookup[0][Shift(c,-3*a)+1];
    }
    int cv(int x) {return x==0?-1:(x==1?0:m/2);}
    long Count(int e,int f,int g,bool line) {
        // H^2(VW+eW^2)+H^3(fZ+gW) with Z=Y+V, t mod 3 is 1 for the line, 0 for the conics.
        lookup=new int[][]{new int[q],new int[q],new int[q]};
        for(int z=-1;z<m;z++)for(int i=0;i<3;i++) {
            int a=(z<0?-1:3*z%m),b=(z<0?-1:(i==0?2*z%m:(z+i-1)%m));
            lookup[i][Neg(Add(a,b))+1]++;
        }
        // H=0 on axes, and H=1 with V=0 or W=0.
        long total=3+RootNumber(-1,cv(f),-1);
        for(int v=0;v<m;v++){
            total+=line ? RootNumber(-1,Add(cv(f),3*v%m),-1)
                        : RootNumber(-1,Add(cv(f),Neg(3*v%m)),Neg(4*v%m));
            total+=RootNumber(-1,Add(cv(f),Neg(3*v%m)),Add(4*v%m,Add(Shift(cv(e),2*v),Shift(cv(g),v))));
        }
        // V nonzero, W=xV nonzero. Use Frobenius orbits on x.
        long[] parts=new long[m];
        Parallel.For(0,m,new ParallelOptions{MaxDegreeOfParallelism=4}, j=>{
            int period=1;
            for(int u=3*j%m;u!=j;u=u*3%m){if(u<j)return;period++;}
            int B=line ? Add(0,Neg(Add(j,Add(2*j%m,3*j%m))))
                       : Add(Neg(0),Add(j,Neg(3*j%m)));
            int C=line ? Add(Add(j,2*j%m),Add(Neg(3*j%m),4*j%m))
                       : Add(Neg(Add(0,j)),Add(Neg(3*j%m),4*j%m));
            int disc=Add(B<0?-1:2*B%m,Neg(Shift(C,j)));
            long acc=disc<0?1:disc%2==0?2:0;
            int J=Add(j,Shift(cv(e),2*j)),K=Shift(cv(g),j);
            for(int i=0;i<m;i++){
                int a=(i+j)%m;
                int b=Add(Shift(B,i),Shift(cv(f),-2*i));
                int c=Add(Shift(C,i),Add(Shift(J,-i),Shift(K,-2*i)));
                acc+=RootNumber(a,b,c);
            }
            parts[j]=acc*period;
        });
        foreach(long z in parts)total+=z;
        return total;
    }
    public static void Tables() {
        Run(true);
        Run(false);
    }
    static void Run(bool line) {
        for(int n=1;n<=10;n++){
            var field=new QuarticCount(n);
            long count=line ? field.Count(0,0,1,true) : field.Count(0,2,2,false);
            Console.WriteLine("{0} {1} {2} {3}",n,field.modulus,count,count-1L-(long)field.q*field.q-2*field.q);
        }
    }
}
