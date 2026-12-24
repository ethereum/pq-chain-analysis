---
id: crocz-9476a7ee-fixed-signer
format: 2
title: CrocZ presale signer is fixed in the code and must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  name: CrocZ
  code: verified
  code_url: https://etherscan.io/address/0x9476a7eebb2382169ec48e90fb05c33d96cea7f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd4fb23f8efcc4dbe13e2a575e76a16c46c77db7e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
unfixed: third-party
action: Keep the presale signer's account free of real code before turning the presale back on, or use the public
  mint.
evidence_level: source
checks:
- id: recover
  source: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  file: CrocZ.sol
  line: 1376
  has: return (_recover(hash, signature) == 0x8f20d89bEe77ea2AbBaF46b5DEF3Ef109ab9d358);
  says: the recovered address is compared with a constant
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: mint
  source: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  file: CrocZ.sol
  line: 1395
  has: require(_verify(_hash(msg.sender), signature),
  says: mintPresale requires that signature
  for:
  - what
- id: signer-code
  code: '0x8f20d89bee77ea2abbaf46b5def3ef109ab9d358'
  is: empty
  says: the presale signer has no code
  for:
  - evidence-2
- id: public
  source: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  file: CrocZ.sol
  line: 1410
  has: function mint(uint256 numberOfMints) public payable {
  says: mint takes no signature
  for:
  - justification
- id: toggle
  source: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  file: CrocZ.sol
  lines:
  - 1441
  - 1442
  has: presaleActive = !presaleActive;
  says: the owner toggles the presale
  for:
  - action
  - what
- id: presale-off
  call: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  fn: presaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - justification
  - what
- id: owner
  nonce: '0xd4fb23f8efcc4dbe13e2a575e76a16c46c77db7e'
  min: 237
  says: the owner is a live account
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: no-1271
  bytecode: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: who-sends
  source: '0x9476a7eebb2382169ec48e90fb05c33d96cea7f2'
  file: 'CrocZ.sol'
  line: 1395
  has: 'require(_verify(_hash(msg.sender), signature), "This hash''s signature is invalid.");'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB58b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CrocZ: mintPresale checks a literal signer; presaleActive is false but the live owner can turn
    it on (dormant); mint() needs no signature: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter
    agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "e8cccdfae4d9e95cf64fa2db57ed5478cc6bcc3400a5e65bf58dd7d81c75853b"
related: []
---

## What happens

CrocZ's mintPresale accepts only a signature that recovers to a signer fixed in the code. If that account takes real code, presale mints are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The presale is off at the block; the owner can turn it back on.

## Evidence

- [_verify](https://etherscan.io/address/0x9476a7eebb2382169ec48e90fb05c33d96cea7f2#code) compares the recovered address with the constant 0x8f20…d358.
- The [presale signer](https://etherscan.io/address/0x8f20d89bee77ea2abbaf46b5def3ef109ab9d358) is an account without code.

## Reviewer notes

### Mechanism

mintPresale (line 1393) requires _verify(_hash(msg.sender), signature), which recovers with OpenZeppelin ECDSA and compares with the literal 0x8f20d89bEe77ea2AbBaF46b5DEF3Ef109ab9d358 (line 1376). No function changes it and the code holds no isValidSignature selector. Under EIP-8151 a signer with real code recovers nothing, so presale mints revert. mint (line 1410) needs no signature once saleActive is on. At the block presaleActive and saleActive are false; the live owner can toggle both. 1,114 of 5,555 are minted. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither selector is in the code.
- Ruled out: a sale closed for good: the owner (nonce 237) can toggle the presale back on and supply is below the cap.
- Ruled out: locked funds: the contract holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
