from cards import *
V=['0x5772e60d62f0d670d0523d516cd47419fe832e47','0xc25ee4ab32e412a4c0972dce8e093bddae6d14ce','0x1c4a02fec7bc0c17cbc4084b362b192e12171196']
import re,yaml
S='0x0618275ceadd535c315eba326a8cde50aa1f3382';OW='0x828f86bc497849043d6ddfc9a72ec3aee18f15df';U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
C9='c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901';K1='0x931250786dfd106b1e63c7fd8f0d854876a45200'
A7='7a78eeaef7adcf781217829e4cd31cd87b965e5c9d9bf6fa7d59436a4fad1540';K2='0x758f33c6871d7b2cf46a53f3ee03665d7507046e'
D5='58a2f38e536ecd7c11fa95ec51a6dcb82a8c1f4c8a2cf276329c31b548fdde9b';K3='0xf0778f2b067f8dcb1d565f688ac301a82f1b7ba2'
OR='79768a0bcc3b4c38462445090fcafc64b5973eb32a3f6c40343bd1a801be0118'
R='0x'+'ab'*20;N='0x'+'cd'*20;FUND='0xca51d2cd74d0318718140442ca32e235754605ec';LP='0x'+ec('0xca51d2cd74d0318718140442ca32e235754605ec','0x'+sel('lpTokenAddress()'))[-40:];OP='0x816dd023c90edfb751eefdcce064aebb3bb2aaed'
p=lambda a:bytes.fromhex(a[2:].rjust(64,'0'));hp=lambda a:a[2:].rjust(64,'0')
rv=lambda r,v,a:(S,bytes.fromhex('79b9123a'+r)+(p(v) if v else bytes(32))+p(a))
fin=lambda a:(U,cd('balanceOf(address)',['address'],[a]))
dec=(U,cd('decimals()',[],[]))
Z='0x00000000';z4=b'\0'*4
def q(k,**f):
    L=['- id: '+k]
    for a,b in f.items():
        a=a.replace('for_','for')
        if a=='override':
            L.append('  override:')
            for ad,c in b.items(): L+=['    "%s":'%ad,'      code: "%s"'%c['code']]
        elif a=='for': L.append('  for: [%s]'%', '.join(b))
        elif a in('fn','reverts','is') and not str(b).startswith('0x'): L.append('  %s: %s'%(a,b))
        else: L.append('  %s: "%s"'%(a,b))
    return '\n'.join(L)+'\n'
def cut(t,i): return re.sub(r'- id: %s\n(?:  .*\n|    .*\n)*'%i,'',t)
for v in V:
    f='/home/user/w6115/triage/contract-%s-signer-key.md'%v[2:10];t=open(f).read();five=v==V[2]
    d=yaml.safe_load(t.split('---')[1]);ck={c['id']:c for c in d['checks']}
    code=ck['taken']['override'][OW]['code'];g=bytes.fromhex(code[code.index('d1801851'):][:200]);x=bytes.fromhex(code[code.index('cf092995'):][:0x164*2+0]) 
    n=int(code[code.index('62',2+0)+2:][:0],16) if 0 else None
    # transfer calldata length: up to the final balanceOf call
    a=code.index('cf092995');b=code.rindex('70a08231');x=bytes.fromhex(code[a:b]);tk=g[-20:]
    m=ck['held']['is'];atk='0x'+code[-40:]
    rs=[rv(C9,None,K1),rv(A7,None,K2)]+([rv(D5,v,K3)] if five else [])
    o='0x'+ec(v,'0x8da5cb5b')[-40:];W_=cd('withdraw(address,uint256,address)',['address','uint256','address'],[U,m,R]);amt='0x'+hex(m)[2:].rjust(64,'0')
    new=[]
    new.append(q('role-2',call=S,data='0x918ab028'+hp(K2)+'0'*64,**{'is':'0x'+A7},says='0x758f33c6 holds a second role for the whole scheme',**{'for':['evidence-3','what']}))
    new.append(q('may-sign-2',call=S,data='0x0250e65e'+A7+hp(v)+'1626ba7e'.ljust(64,'0')+hp(v),**{'is':'0x'+'1'.rjust(64,'0')},says="that second role may pass this vault's signature check too",**{'for':['evidence-3','justification']}))
    new.append(q('key-2-code',code=K2,**{'is':'empty'},says='the second role holder is a plain key',**{'for':['notes']}))
    if five:
        new.append(q('role-3',call=S,data='0x918ab028'+hp(K3)+hp(v),**{'is':'0x'+D5},says='0xf0778f2b holds a third signing role, for this vault only',**{'for':['evidence-3']}))
        new.append(q('may-sign-3',call=S,data='0x0250e65e'+D5+hp(v)+'1626ba7e'.ljust(64,'0')+hp(v),**{'is':'0x'+'1'.rjust(64,'0')},says="the third role may pass this vault's signature check",**{'for':['evidence-3','justification']}))
    new.append(q('stops',call=OW,data=Z,override={OW:{'code':seq([(S,g),(S,bytes.fromhex('79b9123a')+g[4:]),(U,x)],fin(atk))}},reverts='true',says='once the scheme revokes a key\'s role, that key\'s signature is refused',**{'for':['evidence-3','justification','action']}))
    new.append(q('scheme-owner-code',code=OW,**{'is':'empty'},says="the scheme's owner is a plain key",**{'for':['notes','action']}))
    new.append(q('scheme-owner-live',nonce=OW,min=200,says="the scheme's owner has sent over 200 transactions",**{'for':['notes','action']}).replace('min: "200"','min: 200'))
    if five:
        new.append(q('vault-owner',call=v,fn='owner()(address)',**{'is':FUND},says="the vault's owner is a fund contract, not a key",**{'for':['what','notes']}))
        new.append(q('fund-books',call=FUND,fn='externalAssets()(uint256)',**{'is':0},says='the fund counted nothing held outside it',**{'for':['notes']}))
        new.append(q('fund',call=FUND,fn='lpTokenAddress()(address)',**{'is':LP},says='the owner is a fund with this share token',**{'for':['notes']}))
        new.append(q('fund-shares',call=LP,fn='totalSupply()(uint256)',**{'is':int(ec(LP,'0x18160ddd'),16)},says='the fund has issued shares to its depositors',**{'for':['notes']}))
        new.append(q('fund-operator',call=FUND,fn='operatorAddress()(address)',**{'is':OP},says="the fund's operator",**{'for':['notes','justification']}))
        new.append(q('fund-operator-code',code=OP,**{'is':'empty'},says='that operator is a plain key',**{'for':['notes']}))
        X=cd('withdrawFromSubaccount(address,uint256,address)',['address','uint256','address'],[U,m,v])
        ov={OW:{'code':seq(rs,dec)},OP:{'code':seq([(OW,z4),(FUND,cd('updateTotalAssets(uint256)',['uint256'],[m])),(FUND,X)],fin(FUND))}}
        r=ec(OP,Z,ov);assert int(r,16)==m+int(ec(U,'0x'+cd('balanceOf(address)',['address'],[FUND]).hex()),16)
        new.append(q('out',call=OP,data=Z,override=ov,**{'is':r},says="after all three roles are revoked, the fund's operator books the vault's USDC and withdraws all of it into the fund",**{'for':['evidence-3','justification','action']}))
    else:
        new.append(q('vault-owner',call=v,fn='owner()(address)',**{'is':o},says="the vault's own owner, a different account in each vault",**{'for':['whose','what','evidence-3','notes']}))
        new.append(q('vault-owner-code',code=o,**{'is':'empty'},says="the vault's owner is a plain key",**{'for':['notes','justification']}))
        new.append(q('may-sign-owner',call=S,data='0x0250e65e'+OR+hp(v)+'1626ba7e'.ljust(64,'0')+hp(v),**{'is':'0x'+'1'.rjust(64,'0')},says="the vault owner's role may pass this vault's signature check too",**{'for':['notes','justification']}))
        new.append(q('owner-role',call=S,data='0x918ab028'+hp(o)+hp(v),**{'is':'0x'+OR},says="the vault's owner holds that role here",**{'for':['notes','justification']}))
        ov={OW:{'code':seq(rs,dec)},o:{'code':seq([(OW,z4),(v,W_)],fin(R))}}
        assert ec(o,Z,ov)==amt
        new.append(q('out',call=o,data=Z,override=ov,**{'is':amt},says="after both keys' roles are revoked, the vault's owner withdraws its whole USDC by a direct call",**{'for':['evidence-3','justification','whose','action']}))
        tr=cd('transferOwnership(address)',['address'],[N]);rs2=rs+[rv(OR,v,o)]
        ov={OW:{'code':seq(rs2,dec)},N:{'code':seq([(v,W_)],fin(R))},o:{'code':seq([(v,tr),(OW,z4),(N,z4)],fin(R))}}
        r=ec(o,Z,ov);assert r==amt,r
        new.append(q('handover',call=o,data=Z,override=ov,**{'is':amt},says="the owner hands the vault to a contract, the scheme's owner revokes all old roles, and the new owner withdraws everything",**{'for':['action','justification','notes']}))
        ov={OW:{'code':seq(rs2,dec)},o:{'code':seq([(v,tr),(OW,z4),(v,W_)],fin(R))}}
        assert ec(o,Z,ov)[:3]=='ERR'
        new.append(q('old-owner',call=o,data=Z,override=ov,reverts='true',says='after that the old owner can no longer withdraw',**{'for':['notes','action']}))
    r=ec(OW,Z,{OW:{'code':seq([(S,g),(S,bytes.fromhex('79b9123a')+g[4:]),(U,x)],fin(atk))}});assert r[:3]=='ERR';print(v[:8],r[:120])
    t=t.replace('sources:\n- who: "parithosh',''.join(new)+'sources:\n- who: "parithosh',1)
    t=t if five else t.replace('  whose:\n','  whose: users\n',1)
    ju=("A forged key signs the USDC away; the scheme's owner can revoke every key, and the fund still gets the money out." if five else "A forged key signs the USDC away; ending it takes the scheme's owner and the vault's owner, each with a call.")
    ac=("Revoke the vault's signing roles from all three ECDSA keys, and let the fund's operator withdraw directly." if five else "Revoke the signing roles from both ECDSA keys, and have the vault's owner hand the vault to an account with a post-quantum signer.")
    assert len(ju)<=120 and len(ac)<=140,(len(ju),len(ac))
    t=re.sub(r'\njustification: .*','\njustification: "%s"'%ju,t,1);t=re.sub(r'\naction: .*','\naction: "%s"'%ac,t,1)
    if not five:t=t.replace('\nseverity: LOW','\nseverity: MEDIUM',1)
    ev=("- The scheme's [owner](https://etherscan.io/address/%s) can revoke the roles of all three keys; then [the fund](https://etherscan.io/address/%s) that owns the vault can withdraw all its USDC."%(OW,FUND) if five else "- After the scheme's [owner](https://etherscan.io/address/%s) revokes the roles of both operator keys, [the vault's owner](https://etherscan.io/address/%s) still withdraws all its USDC."%(OW,o))
    t=re.sub(r"- The scheme's \[owner\].*",lambda _:ev,t,1)
    if five:
        s="In the simulation the scheme's owner gives the same role to a test key first, which then plays the recovered key. Two more keys may sign here: 0x758f33c6 for the whole scheme and 0xf0778f2b for this vault. The scheme's owner is one live account and can revoke all three. The vault's owner is a contract, a fund that issues shares, so ecrecover never returns it. After the three revocations the fund's operator still books the vault's USDC and withdraws it into the fund with two direct calls: one known operator changes a setting, and the money stays reachable, so LOW."
    else:
        s="In the simulation the scheme's owner gives the same role to a test key first, which then plays the recovered key. A second key, 0x758f33c6, holds another role of the whole scheme that may sign too. The scheme's owner is one live account and can revoke both; the vault's owner then still withdraws everything by a direct call. The vault's owner is a plain key whose role may sign as well, so revoking the two operator keys doesn't end it: the owner has to hand the vault to an account without an ECDSA key, and the scheme's owner has to revoke the old owner's role, which the handover leaves in place. The simulation runs that whole sequence. It takes several parties acting: MEDIUM."
    t=re.sub(r"In the simulation the scheme's owner gives[^\n]*",lambda _:s,t,1)
    t=re.sub(r"### Questions\n\n[^\n]*\n\n",("### Questions\n\nWhose money is it? The vault belongs to a fund, but the fund's books counted none of this USDC at the block.\n\n" if five else ''),t,1)
    t=t.replace('- The rating follows the split proposed to the census on #209 on 2026-12-29.\n',"- whose: "+("open, see Questions; the fund's externalAssets() was 0 at the block." if five else "the vault has its own owner, who can withdraw everything directly; the operator's keys act on it by role.")+'\n')
    t=t.rstrip('\n')+"\n- 2026-12-29: the census's point on #6511, checked here too: ran the revocations and the direct withdrawal; found "+("two more signing keys; LOW holds." if five else "a second operator key and the vault owner's own key; LOW to MEDIUM.")+'\n'
    open(f,'w').write(t)
