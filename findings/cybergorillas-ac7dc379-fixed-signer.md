---
id: cybergorillas-ac7dc379-fixed-signer
format: 2
title: Presale signer is set in the constructor and must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac7dc379c0d72328854578a654710e5190d2c619'
  name: CyberGorillas
  code: verified
  code_url: https://etherscan.io/address/0xac7dc379c0d72328854578a654710e5190d2c619#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa38a30eeaf0b1a353cb151e9522fb8d65e619a31'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: cname
  source: '0xac7dc379c0d72328854578a654710e5190d2c619'
  file: contracts/CyberGorillas.sol
  line: 26
  has: contract CyberGorillas is ERC721, Ownable {
  says: the contract is named CyberGorillas
  for:
  - name
- id: ctor
  source: '0xac7dc379c0d72328854578a654710e5190d2c619'
  file: contracts/CyberGorillas.sol
  line: 45
  has: passwordSigner = initialPasswordSigner;
  says: the constructor assigns passwordSigner
  for:
  - action
  - what
- id: cmp
  source: '0xac7dc379c0d72328854578a654710e5190d2c619'
  file: contracts/CyberGorillas.sol
  line: 100
  has: return recoverSigner(ethSignedMessageHash, signature) == passwordSigner;
  says: isWhitelisted compares the recovered address with passwordSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xac7dc379c0d72328854578a654710e5190d2c619'
  file: contracts/CyberGorillas.sol
  line: 116
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recoverSigner uses ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: fn
  source: '0xac7dc379c0d72328854578a654710e5190d2c619'
  file: contracts/CyberGorillas.sol
  line: 77
  has: function presale(uint256 amount, bytes memory signature) public payable {
  says: presale takes a signature
  for:
  - what
- id: guard
  source: '0xac7dc379c0d72328854578a654710e5190d2c619'
  file: contracts/CyberGorillas.sol
  lines:
  - 78
  - 81
  has: if(publicSale) revert SaleClosed();
  says: presale reverts when publicSale is true and checks supply, whitelist, wallet limit and price
  for:
  - what
- id: mint
  source: '0xac7dc379c0d72328854578a654710e5190d2c619'
  file: contracts/CyberGorillas.sol
  line: 84
  has: _mint(msg.sender, totalSupply);
  says: presale mints to the caller
  for:
  - what
- id: sale
  call: '0xac7dc379c0d72328854578a654710e5190d2c619'
  fn: publicSale()(bool)
  args: []
  is: false
  says: publicSale reads false
  for:
  - what
- id: supply
  call: '0xac7dc379c0d72328854578a654710e5190d2c619'
  fn: totalSupply()(uint256)
  args: []
  is: '56'
  says: totalSupply reads 56
  for:
  - what
- id: max
  call: '0xac7dc379c0d72328854578a654710e5190d2c619'
  fn: MAX_SUPPLY()(uint256)
  args: []
  is: '3333'
  says: MAX_SUPPLY reads 3333
  for:
  - what
- id: sslot
  storage: '0xac7dc379c0d72328854578a654710e5190d2c619'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000a'
  is: '0x0000000000000000000000007d262e9df38c0d98f7f9d2968f580f484fccf76a'
  says: the signer slot holds this address
  for:
  - notes
- id: scode
  code: '0x7d262e9df38c0d98f7f9d2968f580f484fccf76a'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: snonce
  nonce: '0x7d262e9df38c0d98f7f9d2968f580f484fccf76a'
  is: 0
  says: the signer account has nonce 0
  for:
  - what
- id: "who-sends"
  source: "0xac7dc379c0d72328854578a654710e5190d2c619"
  file: "contracts/CyberGorillas.sol"
  line: 84
  has: "_mint(msg.sender, totalSupply);"
  says: "presale acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xac7dc379, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording (minor): the unsigned twin purchase() exists once the owner calls setSaleStatus(true); the
    card makes no only claim, so it stays right'
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The presale signature is recovered with ECDSA; a signer whose account takes
    real code stops recovering.; the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: wording (minor): the unsigned twin purchase() exists once the owner calls setSaleStatus(true); the card
    makes no only claim, so it stays right.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale recovers with ecrecover and compares to passwordSigner, assigned only in the constructor (CyberGorillas.sol:45,100,116); publicSale false, supply 56/3333 read, signer no code."
  claims: "6ef467ef86ff77214f4b140c0c3090609ddc65478354cf3944f1a8f8c7d3ac4f"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale requires !publicSale and isWhitelisted compares ecrecover to passwordSigner set in constructor (lines 45, 100, 116), no setter; 56/3333 minted; signer no code; buyers lose, unfixed third-party"
  claims: "4b917ab38420c9018e8af9638cd3253af938a7c1a2b28f4602e5ec4e5f3c6b97"
related: []
---

## What happens

The presale mint needs an ECDSA signature from one signer set at deployment, with no setter. If its account takes real code, presale mints fail and presale buyers can't make it vouch; an EIP-7702 delegation keeps working. 56 of 3,333 tokens are minted.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0xac7dc379c0d72328854578a654710e5190d2c619#code) compares the recovered address with passwordSigner.

## Reviewer notes

### Mechanism

presale (check fn, guard, mint) calls isWhitelisted (cmp), which recovers with ecrecover (ecrec) and compares with passwordSigner, assigned in the constructor (ctor); slot check sslot reads the signer. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The signer's code and nonce are read by scode and snonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
