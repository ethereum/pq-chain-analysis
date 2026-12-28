---
id: hyb-280067fb-fixed-signer
format: 2
title: 'HYB: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x280067fbe9353dda81af538707ed42467f157beb'
  name: HYB
  code: verified
  code_url: https://etherscan.io/address/0x280067fbe9353dda81af538707ed42467f157beb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ce0f3fd7e8a3527f13fe386c1615a5b6eaff865'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x280067fbe9353dda81af538707ed42467f157beb'
  file: contracts/HYB.sol
  line: 35
  has: require(signerAddress == messagehash.recover(signature), "INVALID MINT SIGNATURE!");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x280067fbe9353dda81af538707ed42467f157beb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x280067fbe9353dda81af538707ed42467f157beb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x280067fbe9353dda81af538707ed42467f157beb'
  file: contracts/HYB.sol
  line: 20
  has: address private signerAddress = 0x95076037D76B6dF18422388c7424dc82d9c9c243;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x95076037d76b6df18422388c7424dc82d9c9c243'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x280067fbe9353dda81af538707ed42467f157beb'
  file: 'contracts/HYB.sol'
  line: 32
  has: 'bytes memory message = abi.encodePacked(msg.sender, ids, amounts);'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x280067fbe9353dda81af538707ed42467f157beb'
  data: '0xd3db15fe000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 20000000000000000
  reverts_with: "INVALID MINT SIGNATURE!"
  says: "a mint with a wrong signature stops at the signature, the first test"
  for: [notes]
- id: state-1
  call: '0x280067fbe9353dda81af538707ed42467f157beb'
  fn: isSalePaused()(bool)
  is: false
  says: "the pause is off"
  for: [notes]
- id: state-2
  call: '0x280067fbe9353dda81af538707ed42467f157beb'
  fn: totalSupply(uint256)(uint256)
  args: ["0"]
  is: "2"
  says: "2 of card 0 minted"
  for: [notes]
- id: guard-1
  source: '0x280067fbe9353dda81af538707ed42467f157beb'
  file: "contracts/HYB.sol"
  line: 60
  has: "function pause(bool _state) external onlyOwner {"
  says: "the owner sets the pause"
  for: [notes]
- id: guard-2
  source: '0x280067fbe9353dda81af538707ed42467f157beb'
  file: "contracts/HYBCards.sol"
  line: 62
  has: "cards[_cardIndex].isCardForSale = _isCardForSale;"
  says: "editCard sets whether a card is for sale"
  for: [notes]
- id: owner-now
  call: '0x280067fbe9353dda81af538707ed42467f157beb'
  fn: owner()(address)
  is: '0x1ce0f3fd7e8a3527f13fe386c1615a5b6eaff865'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0x1ce0f3fd7e8a3527f13fe386c1615a5b6eaff865'
  is: empty
  says: "the owner is a plain account"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "ad06ce61c2aceba554c7f30c67fa60db868ae9f489c4b26df4ab2c0589f1f162"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "5787f7bc88b5abce8f4e517aa726a155a6340b0421f8b81edf42b760716a1a30"
related: []
---

## What happens

HYB accepts a call to mint only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [mint](https://etherscan.io/address/0x280067fbe9353dda81af538707ed42467f157beb#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x280067fbe9353dda81af538707ed42467f157beb#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x9507…c243](https://etherscan.io/address/0x95076037d76b6df18422388c7424dc82d9c9c243), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/HYB.sol, line 31) recovers a signer on line 35 and tests it on line 35 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 20 of contracts/HYB.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: mint needs isSalePaused off, as it is now, and cards for sale with room under their caps; card 0 is one. Only the owner, the plain account 0x1ce0f3fd, can change that (pause, addCard, editCard). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-07-16, recovering 0x9507…c243; 2 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
