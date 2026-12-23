---
id: contract-94fec550-rotate-signer-before-migrating
format: 2
title: Claim contract signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94fec550b491834234682fc84156cc710ec024e9'
  code: bytecode
  code_url: https://etherscan.io/address/0x94fec550b491834234682fc84156cc710ec024e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa971c91043c0a3080ec8622ebda41d721656dc5e'
value:
  usd: 1069
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setParams with a new signer address before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x94fec550b491834234682fc84156cc710ec024e9'
  has: 60006001878787876040516000815260200160405260405161177d94939291906126e0565b6020604051602081039080840390855afa15
  says: the code calls ecrecover (address 1) with all remaining gas on a hash and a signature
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x94fec550b491834234682fc84156cc710ec024e9'
  has: 5b9050600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610a3e576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610a3590612073565b60405180910390fd5b
  says: the recovered address is compared with the address in storage slot 1, else the call reverts
  for:
  - evidence-1
  - what
- id: signer-slot
  call: '0x94fec550b491834234682fc84156cc710ec024e9'
  fn: deployer()(address)
  is: '0xf169dd483939c41fa33fdd32b0398bd1126f7529'
  says: the stored signer in slot 1 is 0xf169...7529
  for:
  - what
- id: unauthorized
  call: '0x94fec550b491834234682fc84156cc710ec024e9'
  fn: claimEth(uint256,bytes)
  args:
  - '1'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b81b'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Unauthorized signature
  says: a well-formed signature by anyone but the stored signer is refused
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x94fec550b491834234682fc84156cc710ec024e9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: pays
  bytecode: '0x94fec550b491834234682fc84156cc710ec024e9'
  has: ff166108fc829081150290604051600060405180830381858888f1
  says: the claim path sends ETH to the caller with a 2,300-gas stipend CALL
  for:
  - what
- id: signer-code
  code: '0xf169dd483939c41fa33fdd32b0398bd1126f7529'
  is: empty
  says: the signer has no code
  for:
  - justification
  - what
- id: setparams-dispatch
  bytecode: '0x94fec550b491834234682fc84156cc710ec024e9'
  has: 637f6594a81461017d
  says: selector 0x7f6594a8 (setParams) jumps to 0x017d
  for:
  - action
- id: setparams-body
  bytecode: '0x94fec550b491834234682fc84156cc710ec024e9'
  has: 5b61049a611017565b73ffffffffffffffffffffffffffffffffffffffff166104b8610594565b73ffffffffffffffffffffffffffffffffffffffff161461050e576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161050590611cee565b60405180910390fd5b81600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff16021790555080600160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550505056
  says: after an owner test, the function writes two address slots, 2 then 1 (the signer)
  for:
  - action
  - evidence-2
  - justification
- id: setparams-owner
  call: '0x94fec550b491834234682fc84156cc710ec024e9'
  fn: setParams(address,address)
  args:
  - '0x1603c89571fceec56a32da30433890a065540b0d'
  - '0x00000000000000000000000000000000000c0ffe'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'Ownable: caller is not the owner'
  says: setParams is refused for anyone but the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xa971c91043c0a3080ec8622ebda41d721656dc5e'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - justification
- id: balance-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94fec550b491834234682fc84156cc710ec024e9'
  is: '592432950191570898'
  at: 17000000
  says: the contract held 0.5924 ETH at block 17,000,000
  for:
  - what
- id: balance-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94fec550b491834234682fc84156cc710ec024e9'
  is: '592432950191570898'
  says: and holds the same amount at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-94fec550, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Claim contract signer must be replaced before its account takes real code. It pays ETH to a caller
    whose claim carries an ECDSA signature from a stored signer address. A signer whose account takes real code
    stops being accepted until the owner replaces it; an EIP-7702 delegation keeps working. Its 0.59 ETH has not
    moved since block 17,000,000. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimEth requires ecrecover to equal slot 1's signer (no ERC-1271, per checks) and owner-only setParams rewrites it, as the bytecode checks show."
  claims: "81b68fa366fa8b72c74ca541bae65e49ca9e3e51f0bef66ded94620b44ae6176"
related: []
---

## What happens

It pays ETH to a caller whose claim carries an ECDSA signature from a stored signer address. A signer whose account takes real code stops being accepted until the owner replaces it; an EIP-7702 delegation keeps working. Its 0.59 ETH has not moved since block 17,000,000.

## Evidence

- [Contract code](https://etherscan.io/address/0x94fec550b491834234682fc84156cc710ec024e9#code): claimEth recovers the signature with ECDSA and reverts with Unauthorized signature unless it matches the stored signer.
- [Contract code](https://etherscan.io/address/0x94fec550b491834234682fc84156cc710ec024e9#code): the owner-only setParams overwrites the stored signer; the owner is an account without code.

## Reviewer notes

### Mechanism

Unverified code, read as bytecode. claimEth(uint256,bytes) (selector 0xe276695f) hashes the caller and amount as text, applies the Ethereum signed-message prefix, recovers with OpenZeppelin 4.x ECDSA (STATICCALL to address 1 with all gas, bytes 0x1759-0x178f) and requires the result to equal storage slot 1 (bytes 0x9ac-0xa3d, else revert 'Unauthorized signature'); slot 1 is the signer ('deployer()'). It then pays the caller the difference to a cumulative total with a 2,300-gas CALL and records it in claimedEth. The code has no ERC-1271 selector and no code-size test on the signer, so a signer with real code is never asked. setParams(address,address) (0x7f6594a8, dispatch at 0x97, body at 0x492) is owner-only and writes slots 2 (the Blubber token) and 1 (the signer). The balance is the same 0.5924 ETH at block 17,000,000 and now; the dossier lists the last recovery at block 16,800,939 and no calls in 90 days. The signer address has nonce 0 and no code, the owner has no code (nonce 127).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19: the signed act is a claim for the caller, and no function lets the owner or the signer do the same by a direct call; depositEth, withdrawEth and withdrawBlub are owner-only and pay the owner.
- Ruled out: PQ-16: the signature is from the stored signer, not the claimant; the claimant is the caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
