#include<iostream>
#include<fstream>
#include<cstring>
using namespace std;

const char*hexset="0123456789ABCDEF";

void get_binary(char*fn,string&s)
{
	fstream f;
	f.open(fn,ios::in|ios::binary);
	if(!f.is_open())
	{
		cerr<<"Cannot open: "<<fn<<".\n";
		exit(2);
	}
	
	while(!f.eof())
	{
		unsigned char c;
		f.read(reinterpret_cast<char*>(&c),1);
		s+=c;
	}
	
	f.close();
}

char htoi(char c)
{
	if(c>='0'&&c<='9')
	{
		return c-'0';
	}
	else if(c>='A'&&c<='F')
	{
		return c-'A'+10;
	}
	else if(c>='a'&&c<='f')
	{
		return c-'a'+10;
	}
	throw "Illegal character!";
}

string b_to_n(char c)
{
	unsigned char*uc=reinterpret_cast<unsigned char*>(&c);
	
	string res="";
	
	res+=hexset[(*uc)/16];
	res+=hexset[(*uc)%16];	
	return res;
}

void save_bin_to_text(const char*fn,string&s)
{
	fstream f;
	f.open(fn,ios::out);
	
	for(long long i=0;i<s.length();i++)
	{
		f<<b_to_n(s[i]);
	}
	
	f.close();
}

void ttb(const char*inp,const char*outp)
{
	fstream finp;
	finp.open(inp,ios::in);
	
	if(!finp.is_open())
	{
		cerr<<"Cannot open "<<inp<<".\n";
		exit(2);
	}
	
	fstream foutp;
	foutp.open(outp,ios::out|ios::binary);
	
	string s;
	finp>>s;
	finp.close();
	
	string res;
	
	cout<<"Finished reading from: "<<inp<<endl;
	
	long long sz=s.length();
	
	for(int i=0;i<s.length();i+=2)
	{
		unsigned char n=0;
		
		n+=htoi(s[i])*16;
		n+=htoi(s[i+1]);
		
		char*ton=reinterpret_cast<char*>(&n);
		res+=(*ton);
	}
	
	cout<<"Finished processing data.\n";
	
	for(int i=0;i<res.length();i++)
	{
		foutp.write(&(res[i]),1);
	}
	cout<<"Finished writing to an output file.\n";
	
	foutp.close();
}

int main(int argc,char**args)
{
	if(argc!=4)
	{
		cerr<<"The number of arguments is not 4.\n";
		return 1;
	}
	
	if(!strcmp(args[3],"btt"))
	{
		string r;
		get_binary(args[1],r);
		
		save_bin_to_text(args[2],r);
	}
	else if(!strcmp(args[3],"ttb"))
	{
		ttb(args[1],args[2]);
	}
	
	return 0;
}
