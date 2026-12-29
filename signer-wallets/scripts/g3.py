import sys;A_=sys.argv[1:];sys.argv=['x']
import w_w21
from w_w21 import *
for f in ('w3a','w4a','w4b','w5-all','w5-dex','w5-fast','w5-av'):
    if os.path.exists(f'/tmp/w9/{f}.yaml'):RES.update(yaml.safe_load(open(f'/tmp/w9/{f}.yaml')) or {})
import g1
from g1 import nxv_,owners,JF
from g2 import own_,px
NUM.update({4:'four',5:'five',6:'six',7:'seven',8:'eight'})
sc=lambda x:[os.path.basename(p) for p in glob.glob(f'/tmp/w9/sc/*{x}*')][0]
def bitgo(x,ntxt,ev1,ev3,mech,extra,held):
    a=[k for k in RES if k[2:10]==x][0]
    make(a,sc(x),"A quantum attacker with two signer keys empties this 2-of-3 wallet",JF(2),ACT,ntxt,ev1,ev3,mech,extra,'',question=WQ)
def one():
    I='0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330';FI='OwnbitMultiSigImplementation.sol'
    init=src('once',I,FI,48,'require(owners.length == 0, "Already initialized");','the owners are set once','evidence-3, justification')
    sp='spend (OwnbitMultiSigImplementation.sol 99) hashes the wallet, the recipient, the amount, the data and a counter, recovers each signature (121) and makes the call.'
    for x in('2b9f31f8','fac18537'):
        a=[k for k in RES if k[2:10]==x][0];own_(a,sc(x),'n',I,FI,121,init,sp);px(sc(x),I)
    J='0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a';FJ='OwnbitMultiSig_Standard.sol'
    for x in('f2c50016','6ee9c261'):
        a=[k for k in RES if k[2:10]==x][0]
        own_(a,sc(x),'chain',J,FJ,131,src('once',J,FJ,52,'require(owners.length == 0, "Already initialized");','the owners are set once','evidence-3, justification'),sp.replace('OwnbitMultiSigImplementation.sol 99','OwnbitMultiSig_Standard.sol 107').replace('(121)','(131)'));px(sc(x),J)
    a='0xb7edb5d79c1cde621f0ad0bdd01cfe85e017d60f'
    own_(a,sc('b7edb5d7'),'n',a,'OwnbitMultiSig.sol',127,src('once',a,'OwnbitMultiSig.sol',57,'isOwner[_owners[i]] = true;','only the constructor writes the owners','evidence-3, justification'),'spend (OwnbitMultiSig.sol 105) hashes the wallet, the recipient, the amount, the data and a counter, recovers each signature (127) and makes the call.')
    for x in('d19d8ee0','749141f0'):
        a=[k for k in RES if k[2:10]==x][0];nxv_(a,sc(x),RES[a]['n'],owners(a),'')
    a='0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
    make(a,sc('8668ae23'),"A quantum attacker with two owner keys empties this fixed-owner wallet",JF(2),ACT,
 f"This wallet pays out when two of its owners sign with ECDSA. The owners are fixed when the wallet is set up, and no function changes them. A quantum attacker who recovers two owner keys sends its {fmt(RES[a]['amt'],18)} ETH to itself.",
 f"- [The wallet's code]({E}{a}#code) recovers each signature with ecrecover and requires two different owners.",
 f"- [The wallet's setup]({E}{a}#code) is the only code that writes the owners, and it cannot run again.",
 "Unverified code, read from the disassembly and a decompiler. The payment (0x0adcf464) takes exactly two signatures over the recipient, the amount, the token and a counter, recovers each, requires a listed owner and no repeat, and pays. It does not read the caller, so any account can send it.\n\nNothing writes the owners after setup and there is no delegatecall. The only thing the owners can do is move the money, which is what this card's action asks.",
 old('8668ae23',{'recover':['what','evidence-1','justification'],'ownerstr':['evidence-1'],'initstr':['evidence-3','justification'],'initwrite':['evidence-3','justification'],'initialized':['evidence-3','justification'],'signernum':['what','evidence-1','justification'],'spendtx':['notes']}),'',question=WQ,notes='- 139 addresses run this code by the migration card; this card covers this address only.\n')
    a='0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37';S_='0xe5dcdc13b628c2df813db1080367e929c1507ca0'
    bitgo('999d6bbd',"This BitGo wallet pays out when one of its three signers calls it with a second signer's ECDSA signature. No function changes the signers. A quantum attacker who recovers two of the keys sends its 503 ETH to itself.",
 f"- [sendMultiSig]({E}{S_}#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.",
 f"- [init]({E}{S_}#code) stores the three signers and runs once; no other function writes them.",
 "sendMultiSig (WalletSimple.sol 181) hashes the word ETHER, the recipient, the amount, the data, an expiry and a sequence number, recovers the signer (546), and requires it to be listed and different from the caller. The attacker needs one key to send the transaction and one to sign. sendMultiSigToken and sendMultiSigBatch check the same way.\n\nNothing changes the signers, and the wallet is a clone of fixed code. The only thing the signers can do is move the money, which is what this card's action asks.",
 old('999d6bbd',{'fixed-signers':['evidence-3','justification','what'],'init-once':['evidence-3','justification','what'],'initialized':['evidence-3'],'onlysigner':['what','evidence-1'],'ecdsa':['what','evidence-1','justification'],'other-signer':['evidence-1'],'notself':['evidence-1'],'no-1271':['notes'],'signer-1':['what'],'signer-2':['what'],'signer-3':['what']}),'ETH')
    a='0xc6e50432a79674e9b8ca0c158246302a658a067c'
    bitgo('c6e50432',"This wallet pays out when one of its three signers calls it with a second signer's ECDSA signature. No function changes the signers. A quantum attacker who recovers two of the keys sends its 533,039 USDC to itself.",
 f"- [The wallet's code]({E}{a}#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.",
 f"- [Its functions]({E}{a}#code) include none that adds, removes or replaces a signer.",
 "Unverified code in the layout of BitGo's WalletSimple, read from the disassembly. The token send (0x0dcd7a6c) hashes the word ERC20, the recipient, the amount, the token, an expiry and a sequence number with the eth_sign prefix, recovers the signer, and requires it to be listed and different from the caller. The attacker needs one key to send the transaction and one to sign.\n\nThe signers are set at deployment and nothing writes them later. The only thing they can do is move the money, which is what this card's action asks.",
 old('c6e50432',{'dispatch':['evidence-3','justification','what'],'gateno':['evidence-1','what'],'selfstr':['evidence-1'],'replaytoday':['notes'],'replaycode':['evidence-1','what','justification'],'no1271a':['notes'],'s0':['what'],'s1':['what'],'s2':['what'],'safemode':['notes']})
,'USDC')
if __name__=='__main__':globals()[A_[0]]()
