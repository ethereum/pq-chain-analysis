---
id: ambireaccount7702-8d6220c9-7702-own-key-only
format: 2
title: "Account logic accepts only the account's own key"
status: confirmed
severity: INFORMATIONAL
justification: "Its validation accepts only the account's own key; taking real code stops its signatures and locks what it holds."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  name: "AmbireAccount7702"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d6220c9961e8dd1844108c854f514e120226e20#code
  proxy_of: 
  copies: 282
  family: a8dadc5a689089c3da1b5dcf9f99e9f5
  upgradeable: "no"
  admin: 
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the EIP-7702 delegation, or add another key with setAddrPrivilege, before taking this logic as real code."
evidence_level: source
checks:
- id: name
  source: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  file: "contracts/AmbireAccount7702.sol"
  line: 13
  has: "contract AmbireAccount7702 is AmbireAccount {"
  says: "the verified logic is AmbireAccount7702"
  for: [name, what]
- id: own
  source: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  file: "contracts/AmbireAccount7702.sol"
  line: 17
  has: "if (key == address(this)) return bytes32(uint256(2));"
  says: "the logic grants the account's own address a privilege in its code"
  for: [action, evidence-1, justification, what]
- id: stored
  source: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  file: "contracts/AmbireAccount7702.sol"
  line: 22
  has: "return getAmbireStorage().privileges[key];"
  says: "every other key's privilege is read from the account's storage"
  for: [evidence-1, what]
- id: setpriv
  source: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  file: "contracts/AmbireAccount.sol"
  line: 98
  has: "require(msg.sender == address(this), 'ONLY_ACCOUNT_CAN_CALL');"
  says: "setAddrPrivilege writes a key's privilege and only the account itself can call it"
  for: [action, evidence-1, justification, what]
- id: exec
  source: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  file: "contracts/AmbireAccount.sol"
  line: 161
  has: "require(privileges(signerKey) != bytes32(0), 'INSUFFICIENT_PRIVILEGE');"
  says: "execute recovers the signer and requires it to hold a privilege"
  for: [evidence-2, what]
- id: uop
  source: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  file: "contracts/AmbireAccount.sol"
  line: 317
  has: "if (privileges(signer) == bytes32(0)) return SIG_VALIDATION_FAILED;"
  says: "user operations need a signature that recovers to a privileged key"
  for: [evidence-2, what]
- id: ecdsa
  source: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  file: "contracts/libs/SignatureValidator.sol"
  line: 113
  has: "signerKey = ecrecover(hash, v, r, s);"
  says: "the standard signature modes recover the signer with ecrecover"
  for: [evidence-2, what]
- id: account-code
  code: "0x8d6220c9961e8dd1844108c854f514e120226e20"
  is: "contract"
  bytes: 8586
  says: "the address runs its own code at the block, not a proxy"
  for: [what, evidence-3]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privileges(address(this)) is 2 in code, other keys only from storage that setAddrPrivilege writes from the account itself; execute and validateUserOp need a privileged recovered signer: PQ-20 holds"
  claims: "265611899585919629bdac77d0f6e08579ab3e41f513e9337e906e42ad38a9a1"
related: []
---

## What happens

ERC-4337 account logic for EIP-7702: privileges(address(this)) returns 2, so the account's own key is privileged and other keys come only from storage the account writes. As a delegation it keeps working; as real code its own key stops counting and EIP-3607 stops it sending.

## Evidence

- The [verified logic](https://etherscan.io/address/0x8d6220c9961e8dd1844108c854f514e120226e20#code) grants the account itself a privilege in code; other keys come from storage only the account writes.
- Its [signed paths](https://etherscan.io/address/0x8d6220c9961e8dd1844108c854f514e120226e20#code) (execute, user operations) recover the signer with ECDSA and require a privileged key.
- [The logic](https://etherscan.io/address/0x8d6220c9961e8dd1844108c854f514e120226e20) runs its own 8,586 bytes of code at the block, not a proxy.

## Reviewer notes

### Mechanism

AmbireAccount7702 privileges(key) returns 2 for address(this), the marker 0x7171 for EntryPoint v0.7, else the stored value (contracts/AmbireAccount7702.sol, lines 16-23). setAddrPrivilege writes a key's privilege and requires msg.sender == address(this) (AmbireAccount.sol, line 98). execute (lines 156-161) and validateUserOp (lines 312-317) recover the signer (ecrecover, SignatureValidator.sol line 113) and require a privilege. As real code its own key would recover nothing and EIP-3607 would stop it sending, so only a key it had added could move its funds.

### Checks

- Header facts: this address alone, at block 26,660,000; 282 addresses run this code; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- Verified source lines were read from the verified source at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: confirmed.
