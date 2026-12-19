---
id: chimerapillarsminter-24e7ec43-rotate-signer-before-migrating
format: 2
title: 'ChimeraPillarsMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No partner uses the signature today. If a delegate turns one on, a signer with real code breaks those mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  name: ChimeraPillarsMinter
  code: verified
  code_url: https://etherscan.io/address/0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe#code
  copies: 1
  admin: '0xbcda7d6f6788b5b77fd96232e489d5bda7b5cbfc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  file: contracts/minter/Blimpie/Verify.sol
  line: 15
  has: address signerCheck = getAddressSigner( _quantity.toString(), _partnerId.toString(), _signature );
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  file: contracts/minter/Blimpie/Verify.sol
  line: 16
  has: return signerCheck == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  file: contracts/minter/Blimpie/Verify.sol
  line: 28
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: partner-condition
  source: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  file: ChimeraPillarsMinter.sol
  lines:
  - 57
  - 59
  has: if (partner.isOS || partner.isMatic) { // Verify signature. require(verify(_quantity, _partnerId, _signature), "Invalid signature.");
  says: mint checks the signature only for a partner marked OpenSea or Polygon
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: partner-0
  call: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  fn: partners(uint256)(string,address,uint256,string,uint16,bool,bool,bool)
  args:
  - 0
  is:
  - Chimerapillars
  - '0x6f3b255efa6b2d4133c4f208e98e330e8caf86f3'
  - 15000000000000000
  - ' '
  - 1
  - false
  - false
  - false
  says: Partner 0 is marked neither Polygon nor OpenSea
  for:
  - what
  - evidence-3
  - notes
- id: partner-1
  call: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  fn: partners(uint256)(string,address,uint256,string,uint16,bool,bool,bool)
  args:
  - 1
  is:
  - Toddlerpillars
  - '0xd6f817fa3823038d9a95b94cb7ad5468a19727fe'
  - 15000000000000000
  - ' '
  - 1
  - true
  - false
  - false
  says: Partner 1 is marked neither Polygon nor OpenSea
  for:
  - what
  - evidence-3
  - notes
- id: partner-2
  call: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  fn: partners(uint256)(string,address,uint256,string,uint16,bool,bool,bool)
  args:
  - 2
  is:
  - Not Your Bro
  - '0x7c87b6ff9c2ec3466c6fac9b89bb58a4bf12a5bb'
  - 15000000000000000
  - ' '
  - 1
  - false
  - false
  - false
  says: Partner 2 is marked neither Polygon nor OpenSea
  for:
  - what
  - evidence-3
  - notes
- id: partner-3
  call: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  fn: partners(uint256)(string,address,uint256,string,uint16,bool,bool,bool)
  args:
  - 3
  is:
  - Not Your Demons
  - '0x0fd1006fc15b1128514cfc9f25b16b6c9ee4fc80'
  - 15000000000000000
  - ' '
  - 1
  - false
  - false
  - false
  says: Partner 3 is marked neither Polygon nor OpenSea
  for:
  - what
  - evidence-3
  - notes
- id: no-partner-4
  call: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  fn: partners(uint256)(string,address,uint256,string,uint16,bool,bool,bool)
  args:
  - 4
  reverts: true
  says: There are only four partners
  for:
  - what
  - evidence-3
  - notes
- id: partner-setter
  source: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  file: ChimeraPillarsMinter.sol
  line: 119
  has: ) external onlyDelegates {
  says: A delegate can edit a partner with editPartner, including its OpenSea and Polygon marks
  for:
  - what
  - action
  - evidence-2
  - notes
- id: delegate-setter
  source: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  file: Delegated.sol
  line: 25
  has: function setDelegate( address addr, bool isDelegate_ ) external onlyOwner{
  says: The owner names the delegates
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe'
  fn: owner()(address)
  is: '0xbcda7d6f6788b5b77fd96232e489d5bda7b5cbfc'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-3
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify recovers with ECDSA and compares it to the stored signer (Verify.sol:15-16), no 1271 selector is in the code, and setSigner (line 28) is owner-only, held by a live EOA."
  claims: "ea641f5a5b0cfb3882228d35541361a8eff0d652b4e615bc6d3a01e15343924a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint checks the signature only for partners marked isOS or isMatic (ChimeraPillarsMinter.sol:57) and none of partners(0..3) is; a delegate can mark one with editPartner (line 109)."
  claims: "62c3e9d90c4c515b117ba55ff3b78a5e7d8c871aaa9171286003919377767254"
related: []
---

## What happens

ChimeraPillarsMinter checks the stored signer's ECDSA signature only for partners marked OpenSea or Polygon, and none of its four partners is. A delegate can mark one; then those mints fail if the signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe#code) checks the signature only for a partner marked OpenSea or Polygon, by ECDSA recovery against the stored signer.
- [setSigner and editPartner](https://etherscan.io/address/0x24e7ec43d38e0f1da47e9fd1c0917f167b837cfe#code) replace the signer and mark a partner; the owner and the delegates it names can call them.
- None of the four partners is marked. The owner is [0xbcda…cbfc](https://etherscan.io/address/0xbcda7d6f6788b5b77fd96232e489d5bda7b5cbfc), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/minter/Blimpie/Verify.sol, line 14) recovers a signer on line 15 and tests it on line 16 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/minter/Blimpie/Verify.sol, line 28) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: none of partners(0..3) has isMatic or isOS set and partners(4) reverts, so line 57 never reaches verify. A delegate can mark a partner with editPartner (line 109), and the owner, an account without code that has sent transactions, names delegates; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no partner uses the signature and how a delegate can turn it on; migration notice and rating stand.
