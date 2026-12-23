---
id: contract-1af8d693-rotate-signer-before-migrating
format: 2
title: Launchpad buy signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the verifier's account takes real code; the owner can then set another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  code: bytecode
  code_url: https://etherscan.io/address/0x1af8d693d57a155c2121700b593f536d4a296bb0#code
  proxy_of: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  copies: 2
  family: 0ba7039dadd382288a5b22de75c87a49
  upgradeable: 'yes'
  admin: '0x14c83eb87abe0ae1588403a44e9880a120dad3a3'
value:
  usd: 184
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifier with setVerifier before the verifier's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) and forwards all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  has: 5b600e549091506001600160a01b0380831691161461132c576040517f8baa579f
  says: the recovered address is compared with the address kept in slot 14, and the call reverts with 0x8baa579f
    when they differ
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  call: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  fn: verifier()(address)
  is: '0x18620ff48b0735b30b03b6e2c8898468db08ea58'
  says: the stored verifier at the block
  for:
  - evidence-1
  - what
- id: slot14
  storage: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  slot: 14
  is: '0x00000000000000000000000118620ff48b0735b30b03b6e2c8898468db08ea58'
  says: slot 14 holds the verifier and, at bit 160, the bot protection flag, which is set
  for:
  - evidence-1
  - evidence-3
  - what
- id: vcode
  code: '0x18620ff48b0735b30b03b6e2c8898468db08ea58'
  is: empty
  says: the verifier's account has no code at the block, so it signs today
  for:
  - what
- id: setter
  bytecode: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  has: 5b610b556118ab565b600e80546001600160a01b0319166001600160a01b0392909216919091179055
  says: setVerifier runs the owner check and rewrites the address in slot 14
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsel
  selector: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  fn: setVerifier(address)
  says: setVerifier is in the implementation's dispatcher
  for:
  - evidence-2
- id: setowner
  call: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x14c83eb87abe0ae1588403a44e9880a120dad3a3'
  is: 0x
  says: the owner can call setVerifier at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setother
  call: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: owner
  call: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  fn: owner()(address)
  is: '0x14c83eb87abe0ae1588403a44e9880a120dad3a3'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ocode
  code: '0x14c83eb87abe0ae1588403a44e9880a120dad3a3'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: onon
  nonce: '0x14c83eb87abe0ae1588403a44e9880a120dad3a3'
  min: 44
  says: the owner has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
- id: plain
  bytecode: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  has: 5b600e54600160a01b900460ff1615806114645750600054604051631ec43989
  says: the plain buy reads the flag at bit 160 of slot 14 and, when it is set, asks the whitelist contract about
    the caller
  for:
  - evidence-3
  - what
- id: trap
  bytecode: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  has: 5b15611478576114738282612353565b611490565b34600d600082825461
  says: when the flag is set and the caller is not whitelisted, the plain buy adds msg.value to slot 13 instead
    of buying
  for:
  - evidence-3
  - what
- id: paused
  call: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: fee
  call: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  fn: feeBalance()(uint256)
  is: '13115453356608516'
  says: about 0.0131 ETH of what it holds is the operator's fee balance
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  is: '101883975996501572'
  says: it holds about 0.1019 ETH at the block, the rest of it pool reserves
  for:
  - what
  - whose
- id: fee22
  call: '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  fn: feeBalance()(uint256)
  is: '13115453356608516'
  at: 22000000
  says: the fee balance was the same at block 22,000,000 (2025-03-08)
  for:
  - what
- id: bal22
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1af8d693d57a155c2121700b593f536d4a296bb0'
  is: '101883975996501572'
  at: 22000000
  says: the ETH balance was the same at block 22,000,000 (2025-03-08)
  for:
  - what
- id: no1271
  selector: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - notes
- id: no1271old
  bytecode: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  has: 20c13b0b
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - notes
- id: implinit
  storage: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0xffffffffffffffff'
  says: the implementation's initializers are disabled at its own address
  for:
  - notes
- id: implowner
  storage: '0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0'
  says: the implementation has no owner at its own address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1af8d693, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Launchpad proxy (unverified implementation, judged from bytecode): a buyer off the whitelist
    buys only with a signature from the stored verifier key, an account without code; only the owner (live, no code)
    can replace it with setVerifier. Dormant, not closed. INFORMATIONAL PQ-17 notice; candidate; refuter agreed.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed buy recovers against the verifier in slot 14 and reverts on mismatch; setVerifier is owner-only and the owner is live with no code; re-read at the block"
  claims: "c706d3d4dce25463c987917d0599ff0395c99afec2d3a1bb41126d3089458586"
related: []
---

## What happens

Buyers off the whitelist buy only with a signature from a stored verifier key; with bot protection on, as now, a plain buy just keeps their ETH. If that key's account takes real code, signed buys fail until the owner sets a new verifier. Its ETH and fee balances are the same as in March 2025.

## Evidence

- [The signed buy](https://etherscan.io/address/0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce#code) recovers the signature with ecrecover and reverts unless it matches the stored verifier.
- [setVerifier](https://etherscan.io/address/0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce#code) rewrites that key; only the owner, an account without code, can call it.
- [A plain buy](https://etherscan.io/address/0x50aa766d72ea8e3cb78be4b9eb360f30b7a244ce#code) by a buyer off the whitelist only adds the ETH to a bot fee while the protection flag is set, as it is.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation is unverified, so this reading is from its bytecode. The signed buy (selector 0xb3daf4ff: token, amount, deadline, signature) is nonReentrant and whenNotPaused. It asks the whitelist contract in slot 0 whitelistedUsers(caller); a whitelisted caller skips the signature. Otherwise the deadline must be at most 900 seconds ahead and above the caller's last one (mapping in slot 15), the signature must be 65 bytes with low s, and ecrecover (all gas forwarded) of the eth_sign hash of keccak256(caller, token, deadline) must equal the address in the low 160 bits of slot 14, else it reverts with 0x8baa579f. It then runs the same internal buy as the plain buy. The plain buy (0xcce7ec13) runs that buy only when the flag at bit 160 of slot 14 is clear or the caller is whitelisted; otherwise it adds msg.value to slot 13 (botFee) and returns. setVerifier (0x5437988d) runs the owner check (OZ Ownable namespaced slot) and rewrites the low 160 bits of slot 14; selector 0xbb89d0f8 (owner only) rewrites the flag bit. At the block the verifier 0x18620ff4… has no code, the flag is set, the contract is not paused, and the owner 0x14c83eb8… is an account without code that has sent 44 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: neither isValidSignature selector is in the implementation, and the recovered address is compared directly with slot 14.
- Ruled out: a direct path for the same buyers: a plain buy by a non-whitelisted caller only adds the ETH to the bot fee while the flag is set; the owner can clear the flag (0xbb89d0f8) or whitelist buyers, which are other owner actions, not a buyer's direct call.
- Ruled out: the implementation used on its own: its initializers are disabled (initialized version 2^64-1) and it has no owner, so this proxy is the address in use.
- Ruled out: a break with nobody migrating: the recovery forwards all gas, and the dossier lists no replay that fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
