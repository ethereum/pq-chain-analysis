---
id: tomi-china-644239ab-rotate-signer-before-migrating
format: 2
title: Purchase signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures stop counting once the signer account has real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  name: tomi_China
  code: verified
  code_url: https://etherscan.io/address/0x644239ab43ef12e0319670a9c666afcc554b4b34#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14b3ceb0434251a1c9999903c5b6d66647e9518b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 14
  has: contract tomi_China is Ownable
  says: the contract is named tomi_China
  for:
  - name
- id: ecdsa
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  lines:
  - 294
  - 317
  has: ecrecover(getSignedHash(encodedMessageHash), v, r, s)
  says: verifySign compares signerWallet with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  lines:
  - 105
  - 107
  has: function changeSigner(address _signer) public onlyOwner
  says: changeSigner replaces signerWallet and is onlyOwner
  for:
  - action
  - justification
- id: guard
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: require(owner() == _msgSender()
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - justification
- id: owner
  call: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  fn: owner()(address)
  is: '0x14b3cEB0434251A1C9999903C5B6d66647E9518b'
  says: owner() reads this address
  for:
  - action
  - justification
- id: ownercode
  code: '0x14b3ceb0434251a1c9999903c5b6d66647e9518b'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: signercode
  code: '0xce32fddb8f960e6b00008c5a513ad75dbf5432bf'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0xce32fddb8f960e6b00008c5a513ad75dbf5432bf'
  is: 2
  says: the signer account has sent 2 transactions
  for:
  - notes
- id: signer
  call: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  fn: signerWallet()(address)
  is: '0xcE32FDdB8F960E6B00008c5A513ad75dBf5432Bf'
  says: signerWallet reads this address
  for:
  - notes
- id: eth
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 116
  has: function purchaseWithEth(
  says: purchaseWithEth exists
  for:
  - what
- id: usdt
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 166
  has: function purchaseWithUsdt(
  says: purchaseWithUsdt exists
  for:
  - what
- id: ethbuy
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 123
  has: require(buyEnable, "Wait for buy Enable");
  says: purchaseWithEth requires buyEnable
  for:
  - what
- id: usdtbuy
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 174
  has: require(buyEnable, "Wait for buy Enable");
  says: purchaseWithUsdt requires buyEnable
  for:
  - what
- id: buy
  call: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  fn: buyEnable()(bool)
  is: false
  says: buyEnable reads false
  for:
  - what
- id: toggle
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  lines:
  - 97
  - 99
  has: function toggleBuyEnable() public onlyOwner
  says: the owner flips buyEnable
  for:
  - notes
- id: ethcall
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 125
  has: verifySign(
  says: purchaseWithEth calls verifySign
  for:
  - what
- id: usdtcall
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 176
  has: verifySign(
  says: purchaseWithUsdt calls verifySign
  for:
  - what
- id: cmp
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 314
  has: signerWallet ==
  says: verifySign compares signerWallet with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: vsfn
  source: '0x644239ab43ef12e0319670a9c666afcc554b4b34'
  file: contracts/tomi_china.sol
  line: 294
  has: function verifySign(
  says: verifySign is a function
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x644239ab, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures stop counting once the signer account has real code; the owner
    can replace the signer first.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySign (tomi_china.sol:294-317) requires signerWallet == ecrecover; both purchases call it after require(buyEnable), buyEnable reads false, changeSigner is onlyOwner, owner is an EOA."
  claims: "3df80a1a82b79b47df4edfcdee6c6944f598f4a901e9d8fec58db6bc6e09b25f"
related: []
---

## What happens

purchaseWithEth and purchaseWithUsdt need a signature that ecrecover returns as signerWallet. A signer that moves to real code stops counting. buyEnable reads false, so both purchases revert now.

## Evidence

- [verifySign](https://etherscan.io/address/0x644239ab43ef12e0319670a9c666afcc554b4b34#code) compares signerWallet with the ecrecover result.

## Reviewer notes

### Mechanism

ecdsa shows verifySign comparing signerWallet with ecrecover. setter and guard show changeSigner is onlyOwner; owner reads the owner and ownercode that it has no code. eth and usdt show both purchases require buyEnable, which buy reads as false, and toggle shows the owner flips it. ethcall and usdtcall show both purchases call verifySign; cmp shows the signerWallet comparison.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signercode and signernonce read the signer account: no code, nonce 2, so it has not moved to real code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
