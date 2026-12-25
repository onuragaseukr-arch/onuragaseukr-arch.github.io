# Site dosyalarını uygulamanın içine kopyalar: python3 www.py <site klasörü>
import re,sys,shutil,os
S=sys.argv[1];W=os.path.join(os.path.dirname(os.path.abspath(__file__)),'app/src/main/assets/www')
for f in('lang.js','privacy.html'):shutil.copy(os.path.join(S,f),W)
s=open(os.path.join(S,'index.html')).read()
s,n=re.subn(r"if\('serviceWorker'in navigator\).*?\n","",s,count=1);assert n==1
s,n=re.subn(r'<link rel="manifest"[^\n]*?<meta name="theme-color"','<meta name="theme-color"',s,count=1);assert n==1
s=s.replace('src:url(LilitaOne-Regular.ttf),','src:');open(os.path.join(W,'index.html'),'w').write(s)
