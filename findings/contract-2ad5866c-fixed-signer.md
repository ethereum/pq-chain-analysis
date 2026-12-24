---
id: contract-2ad5866c-fixed-signer
format: 2
title: Drop claims stop if the fixed claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  code: bytecode
  code_url: https://etherscan.io/address/0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9bb69e4ddda0a1865fec3ba828787e6f886750f7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code while claims are wanted, or deploy a new contract with
  a new signer.
evidence_level: bytecode
checks:
- id: claim-fn
  selector: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  fn: claim(bytes32,address,uint256,bytes)
  says: the code has the claim function
  for:
  - what
- id: recover-eq
  bytecode: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  has: 7f0000000000000000000000003b44c7d2cd4a7a646c7eb9276812f4e874b1cbd66001600160a01b0316816001600160a01b0316146109fa
  says: the recovered address is compared with the signer 0x3b44…cbd6, an immutable written in the runtime code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  has: 70496e76616c6964207369676e6174757265
  says: a mismatch reverts with "Invalid signature"
  for:
  - evidence-1
  - what
- id: sign-address
  call: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  fn: signAddress()(address)
  is: '0x3b44c7d2cd4a7a646c7eb9276812f4e874b1cbd6'
  says: the claim signer is 0x3b44…cbd6
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0x3b44c7d2cd4a7a646c7eb9276812f4e874b1cbd6'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x3b44c7d2cd4a7a646c7eb9276812f4e874b1cbd6'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: no-1271
  selector: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-proxy
  storage: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
  - what
- id: all-gas
  bytecode: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to precompile 1 forwards all remaining gas
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: deployed
  code: '0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe'
  is: empty
  at: 22531585
  says: the contract did not exist before block 22,531,586
  for:
  - notes
- id: "who-sends"
  call: "0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe"
  data: "0x54313918111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Drop not found"
  says: "any account can send claim: a plain one is stopped by a check on its input, not by who it is"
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
- who: r-2ad5866c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified drop contract: claim pays only when the signature recovers (all gas) to the fixed
    signer 0x3b44...cbd6 (no code, nonce 0), with no setter, upgrade or ERC-1271; open (anyone can open a drop for
    a 0.08 ETH fee; the owner is live). Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed;
    no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified drop contract: claim pays only when the signature recovers (all gas) to the fixed signer 0x3b44...cbd6 (no code, nonce 0), with no setter, upgrade or ERC-1271; open (anyone can open a dr..."
  claims: "67557fe783a8006355c7686b3f41d3aa425204c92c360da7b3611345d1348c5e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "2f9048fcedab324cfc07943001faa2cafd239c6735ceb854749635233bb33a21"
related: []
---

## What happens

This token drop contract pays a claim only when it carries a signature from one signer address, written into its code, which cannot be upgraded. If that signer's account takes real code, every claim fails. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x2ad5866ccac6f9b83baffd14bcc08169b1c59bbe#code) compares the recovered address with a fixed signer and otherwise reverts with "Invalid signature".
- [The signer](https://etherscan.io/address/0x3b44c7d2cd4a7a646c7eb9276812f4e874b1cbd6) has no code at the block and has never sent a transaction.

## Reviewer notes

### Mechanism

claim(bytes32,address,uint256,bytes) (selector 0x54313918) checks that the drop exists, that the caller has not claimed and that the claim fee is paid, then hashes the caller, the amount, the drop id and the chain id (offset 0x8db), wraps it as an eth_sign message (0x910), recovers it with OpenZeppelin-style ECDSA (0x11e4, low-s check; the precompile call at 0x13db forwards all gas) and requires the result to equal the immutable 0x3b44c7d2cd4a7a646c7eb9276812f4e874b1cbd6 (0x986-0x9be), else reverts "Invalid signature". It then marks the claim and pulls reward tokens with transferFrom from the drop creator (decompiled reading). signAddress() and defaultInvitor() both return the same immutable. The immutable sits in the runtime code; the address is not a proxy and has no upgrade function, so only a new deployment changes the signer. The contract holds no ETH; the 0.08 ETH drop fee goes to the owner (decompiled reading). The signer has no code and nonce 0, so it has only signed off chain; who holds it is not shown on chain. The contract was deployed at block 22,531,586. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature(bytes32,bytes) is absent from the code and the recovered address is compared directly (0x986-0x9be).
- Ruled out: a direct claim path without a signature: claim is the only function that recovers (one STATICCALL to precompile 1), and the owner functions (setFee, withdrawETH, withdrawToken, transferOwnership) do not pay claims.
- Ruled out: the signer being already a contract or unset: signAddress() returns 0x3b44…cbd6, which has no code at the block.

### Questions

- Is the claim path in use? The row shows no call in the 90 days to the block. The DropCreated logs (topic 0x2e67a644a22881d79a1793af94f73a9b27b277eb78e7e822951aa163fdb9a6cf) from block 22,531,586 to 26,438,999 would show whether any drop exists; the gateway limits log reads to 2,000 blocks. If none exists, the path is dormant and anyone who pays the drop fee could reopen it (decompiled reading of 0xa578c087).
- Who holds the signer key 0x3b44c7d2cd4a7a646c7eb9276812f4e874b1cbd6? Nothing on chain names it; it is not the owner 0x9bb69e4ddda0a1865fec3ba828787e6f886750f7.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
