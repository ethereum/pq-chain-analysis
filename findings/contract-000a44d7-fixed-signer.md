---
id: contract-000a44d7-fixed-signer
format: 2
title: Token distributor refuses claims if its signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  name: "Distributor"
  code: verified
  code_url: https://etherscan.io/address/0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec#code
  copies: 3
  family: c863ba7800d32ce0a92d4e1e6bb3b5cf
  upgradeable: 'no'
  admin: '0x85f45b3ab65132b38b71e19ff9cf33106217a644'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the signing key's account takes real code, deploy a new distributor with another key and move tokens
  out with emergencyWithdraw.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  has: 7f000000000000000000000000d7cb7f791bb97a1a8b5afc3aec5fbd0bec4536a56001600160a01b031661036c82846106d3565b6001600160a01b03161461039357604051638baa579f
  says: claim compares the recovered address with the constant key 0xd7cb...36a5 in the code and reverts with InvalidSignature
    when it differs
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  has: 608060405234801561001057600080fd5b50600436106100885760003560e01c80638da5cb5b1161005b5780638da5cb5b1461012f57806395ccea6714610140578063c7537f3614610153578063f2fde38b1461016657600080fd5b80630c9cbf0e1461008d578063238ac933146100cb578063715018a61461010a57806384b0196e14610114575b600080fd
  says: the dispatcher has eight functions and reverts on anything else; none of them sets the key
  for:
  - action
  - justification
  - what
- id: no-setsigner
  selector: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - notes
- id: signer
  call: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  fn: signer()(address)
  is: '0xd7cb7f791bb97a1a8b5afc3aec5fbd0bec4536a5'
  says: the trusted signing key is 0xd7cb...36a5
  for:
  - what
- id: signer-eoa
  code: '0xd7cb7f791bb97a1a8b5afc3aec5fbd0bec4536a5'
  is: empty
  says: the signing key's account has no code, so it signs today
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xd7cb7f791bb97a1a8b5afc3aec5fbd0bec4536a5'
  is: 1541
  says: the signing key has sent 1,541 transactions
  for:
  - evidence-2
- id: domain
  call: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Distributor
  - '1'
  - 1
  - '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract signs claims under the EIP-712 domain Distributor, version 1
  for:
  - what
- id: ew
  bytecode: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  has: 5b61021e610501565b6102446102336000546001600160a01b031690565b6001600160a01b038416908361064f56
  says: emergencyWithdraw checks the caller is the owner and transfers the token to the owner
  for:
  - action
  - what
- id: owner
  call: '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  fn: owner()(address)
  is: '0x85f45b3ab65132b38b71e19ff9cf33106217a644'
  says: the owner is 0x85f4...a644
  for:
  - action
  - what
- id: owner-eoa
  code: '0x85f45b3ab65132b38b71e19ff9cf33106217a644'
  is: empty
  says: the owner is an account without code that can still call emergencyWithdraw
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: "who-sends"
  call: "0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec"
  data: "0xc7537f3600000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "ECDSA: invalid signature"
  says: "any account can send claim: a plain one is stopped by the signature check, not by who it is"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-000a44d7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EIP-712 Distributor (not a presale, as the old note said): claim pays only on one
    ECDSA key that is a constant in the code, with no setter, no ERC-1271 path and no fixed gas. Migration notice
    (PQ-17), re-rated from MEDIUM to INFORMATIONAL; the live owner can still empty it with emergencyWithdraw, so
    nothing is locked; holds nothing at the block. whose empty. Refuter agreed; no corrections. Candidate on bytecode
    evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: cmp+rec show claim recovers via precompile and requires the fixed key 0xd7cb...36a5; dispatch and no-setsigner show no function replaces it; signer-eoa shows the key signs today \u2014 PQ-17 fits."
  claims: "23b56e24f6d9856fcdbaa0e792b41a4914985d3f57b0f9a1cba2abc9ae0eb2d0"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fixed key's recovery, the setter-free dispatcher and the owner's withdrawal path are all checked at the block; only the key's move to code stops claims"
  claims: "8cbde49552bfebed948500cb8f4b61d9659eeb11a1c1d4f43f2bc37dcb0cbadf"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "b4bd27476ad266b8b20b1499ccd405754d041b7a056bcd259c3210c3c05202ab"
related: []
---

## What happens

This distributor pays token claims only when one key, fixed in its code, signs them with ECDSA. No function replaces the key, so if its account takes real code every claim is refused. Claimants cannot make it vouch. The owner can still withdraw any token. It holds no ETH at the block.

## Evidence

- The [contract's code](https://etherscan.io/address/0x000a44d75fb43f9f51d2b01e5318d2d14281a3ec#code) compares the recovered signer with a constant key and reverts with InvalidSignature otherwise.
- The [signing key](https://etherscan.io/address/0xd7cb7f791bb97a1a8b5afc3aec5fbd0bec4536a5) is an account without code that has sent 1,541 transactions.

## Reviewer notes

### Mechanism

The code was read from bytecode. claim(address,address,uint256,bytes) (selector 0xc7537f36) rejects a zero token and a zero amount, builds an EIP-712 digest (domain name Distributor, version 1) over the two addresses and the amount, recovers it through the ecrecover precompile with all remaining gas (GAS STATICCALL at 0xbc0), and requires the result to equal the constant 0xd7cb7f79...36a5 pushed from the code (PUSH32 at 0x339), else InvalidSignature. It then reads claimed[a][b], pays the difference between the signed cumulative amount and what was claimed, and stores the new total. signer() returns the same constant. The dispatcher has eight selectors only: owner, emergencyWithdraw, claim, transferOwnership, claimed, signer, renounceOwnership, eip712Domain; none sets the key. emergencyWithdraw(address,uint256) is onlyOwner and transfers the token to the owner. The owner is an account without code. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: the recovery call forwards all gas (GAS before STATICCALL), so nothing breaks at activation with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a key setter or upgrade: the dispatcher lists eight functions, none sets the key; the key is a PUSH32 constant, not storage; no DELEGATECALL.
- Ruled out: the earlier note's 'presale with deposit': this code has no deposit function; it is a claim distributor.
- Ruled out: a signature-rechecked rating: nothing shows a claimant acted on a signature it cannot undo, and the owner can withdraw the tokens at any time, so claim signatures carry no guarantee migration would void.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
