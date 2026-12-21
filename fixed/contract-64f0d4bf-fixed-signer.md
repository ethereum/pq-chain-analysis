---
id: contract-64f0d4bf-fixed-signer
format: 2
title: This solver order book's jobs stop if its attestation signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key takes real code; the owner can pause and set another signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x64f0d4bf30632fb1694a347e27c6f127e596db83#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x4b19d4038c08ca037e99a4920a2b6aeda28fec46"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the signer key takes real code, pause and call setSigner with a key that stays without code.
evidence_level: bytecode
checks:
- id: signer
  call: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  fn: signer()(address)
  is: "0x0b7607ad8b52185a09ae888ac17e9563dffd816c"
  says: signer() is 0x0b7607ad8b52185a09ae888ac17e9563dffd816c
  for:
  - what
  - evidence-1
- id: owner
  call: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  fn: owner()(address)
  is: "0x4b19d4038c08ca037e99a4920a2b6aeda28fec46"
  says: owner() is 0x4b19d4038c08ca037e99a4920a2b6aeda28fec46
  for:
  - what
  - evidence-2
  - admin
- id: setter
  selector: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  fn: setSigner(address)
  says: setSigner(address) is in the runtime
  for:
  - what
  - evidence-2
- id: settercaller
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "7f0000000000000000000000004b19d4038c08ca037e99a4920a2b6aeda28fec466001600160a01b031690611954338314"
  says: at 0x191f-0x194f setSigner pushes the owner constant, masks it and compares CALLER with it, so only that address replaces the signer
  for:
  - what
  - evidence-2
- id: prec
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: isvalid
  selector: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks itself
  for:
  - what
- id: slot
  storage: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  slot: "0x2"
  is: "0x00000000000000000000000b7607ad8b52185a09ae888ac17e9563dffd816c00"
  says: slot 2 holds the signer 0x0b7607ad shifted left by 8 bits
  for: [evidence-1, notes]
- id: cmp-signer
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "60025460081c6001600160a01b03908116911614"
  says: a recovered address is compared (EQ) with slot 2 shifted right by 8
  for: [evidence-3, what]
- id: cmp-owner
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "7f0000000000000000000000004b19d4038c08ca037e99a4920a2b6aeda28fec46"
  says: the runtime pushes the owner constant at eight sites, among them isValidSignature's comparison
  for: [evidence-3, notes]
- id: mismatch
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "50505015610eee57"
  says: when the comparison fails, 0xf05de9ef jumps to the revert at 0xeee
  for: [what, evidence-1]
- id: err-att
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "7224a72b20a624a22fa0aa2a22a9aa20aa24a7a7"
  says: that revert carries INVALID_ATTESTATION
  for: [what, evidence-1]
- id: err-solver
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "6d24a72b20a624a22fa9a7a62b22a9"
  says: a job also needs a registered solver, else INVALID_SOLVER
  for: [notes]
- id: depository
  bytecode: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  has: "7f0000000000000000000000004cd00e387622c35bddb9b4c962c136462338bc31"
  says: the job pays out to the fixed depository 0x4cd0...bc31
  for: [what, evidence-2]
- id: not-paused
  call: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  data: "0x5c975abb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the contract is not paused at the block
  for: [evidence-3, notes]
- id: pause-owner
  call: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  data: "0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4b19d4038c08ca037e99a4920a2b6aeda28fec46"
  is: "0x"
  says: the owner can pause
  for: [justification, action, evidence-3]
- id: rotate-owner
  call: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x4b19d4038c08ca037e99a4920a2b6aeda28fec46"
  reverts_with: "PAUSE_FIRST"
  says: setSigner passes the owner gate and asks for a pause first (PAUSE_FIRST)
  for: [justification, action, evidence-3]
- id: rotate-other
  call: "0x64f0d4bf30632fb1694a347e27c6f127e596db83"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "OWNER_ONLY"
  says: anyone else is refused (OWNER_ONLY)
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a signer mismatch in 0xf05de9ef reverts INVALID_ATTESTATION; setSigner passes the owner gate after a pause, refused to others; not paused"
  claims: "413781e4a14d99279527cb2252f8cd7d4f01cdf1d60018ff9d5e4a3e158bb8ec"
related: []
---

## What happens

This order book pays a registered solver's job out of its own funds to a fixed depository only with an attestation that ecrecover returns its stored signer for; a mismatch reverts. If the signer's account takes real code, every job reverts until the owner pauses and sets another signer.

## Evidence

- [0xf05de9ef](https://etherscan.io/address/0x64f0d4bf30632fb1694a347e27c6f127e596db83#code) compares the recovered address with the signer in slot 2 and reverts INVALID_ATTESTATION on a mismatch.
- Each job then pays out to the fixed [depository](https://etherscan.io/address/0x4cd00e387622c35bddb9b4c962c136462338bc31), within a per-day spent counter.
- The [owner](https://etherscan.io/address/0x4b19d4038c08ca037e99a4920a2b6aeda28fec46) can pause; setSigner passes its owner gate and asks for the pause first, and refuses anyone else.

## Reviewer notes

### Mechanism

0xf05de9ef takes a job (INVALID_ORDER_SIZE, INVALID_ORDER_SHAPE, INVALID_JOB), builds an EIP-712 digest, recovers it through OpenZeppelin's tryRecover (ecrecover at pc 0x2b5e) and compares the result with slot 2 shifted by 8 bits (pc 0xfd7). At pc 0x966 a false result jumps to 0xeee, which reverts INVALID_ATTESTATION. It then requires the job's solver to be registered (slot 5) with its own Ethereum-signed-message signature (else INVALID_SOLVER), increments the nonce (slot 3) and a per-day counter (slot 6), and pays the contract's ETH or tokens to the depository. No CALLER check gates it. setSigner requires CALLER == owner and the contract paused. isValidSignature answers for the owner only. Under EIP-8151 a signer with code recovers nothing and every job reverts.

### Checks

- eth_getCode at block 26,590,000: 12,620 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no upgradeTo, upgradeToAndCall or upgrade selector; upgradeable left empty
- owner() at block 26,590,000: 0x4b19d4038c08ca037e99a4920a2b6aeda28fec46, the same address setSigner compares CALLER with
- Sourcify/Blockscout for 0x64f0d4bf30632fb1694a347e27c6f127e596db83: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- read the runtime as bytecode: signer() and owner() getters, the setSigner body at 0x1905, the ecrecover call and the 0x1626ba7e selector
- Second reading at block 26,590,000: slot 2 read; the ERC-1271 answer is for the owner, not the signer, as the scaffold said.
- The owner can rotate the signer before it moves to real code; that part of the earlier question is settled.
- Third reading, from the runtime and reads at block 26,590,000.
- Live: not paused; nonce() is 0, so no job has run yet.
- Out of scope here: the solver's own signature, also recovered with ecrecover, is a second signer of each job.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): signer slot and both comparisons read; the mismatch branch of 0xf05de9ef is still open.
- 2026-12-11: third reading (#1548): the mismatch reverts INVALID_ATTESTATION; the owner pauses then rotates; question settled; awaits the node re-check.
