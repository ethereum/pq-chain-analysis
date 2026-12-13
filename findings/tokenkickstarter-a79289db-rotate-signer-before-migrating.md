---
id: tokenkickstarter-a79289db-rotate-signer-before-migrating
format: 2
title: Signed TKS claims stop if the claim signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only if the signer's account takes real code, and the owner can set a new signer first; 7702 delegations
  keep working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  name: TokenKickstarter
  code: bytecode
  code_url: https://etherscan.io/address/0xa79289db22eb16013d8044a64050691f4f3261c1#code
  proxy_of: '0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd127a3b1ef6ee2059f0d33ad7a735a2abe9a959b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new claim signer with setClaimSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: impl
  code: '0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b'
  is: contract
  bytes: 9663
  says: the code behind the proxy is 9,663 bytes
  for:
  - notes
- id: proxy
  storage: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b'
  says: the proxy's implementation slot names 0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b
  for:
  - notes
- id: signer
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: claimSigner()(address)
  is: '0x8896201abdd464903bbdb860843f8cddb4bac4df'
  says: the stored claim signer is 0x8896201abdd464903bbdb860843f8cddb4bac4df
  for:
  - evidence-2
  - what
- id: slot
  storage: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  slot: 10
  is: '0x8896201abdd464903bbdb860843f8cddb4bac4df'
  says: slot 10 of the proxy holds 0x8896201abdd464903bbdb860843f8cddb4bac4df
  for:
  - evidence-1
  - what
- id: getter
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: claimSigner()(address)
  is: '0x0000000000000000000000000000000000000d1e'
  override:
    '0xa79289db22eb16013d8044a64050691f4f3261c1':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000d1e'
  says: 'claimSigner() answers slot 10: with slot 10 overridden to 0x...0d1e it returns 0x...0d1e'
  for:
  - evidence-1
- id: sig-ok
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  data: '0x5a207a760000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000414e98fa74f9a741bbceac0760beb305981269afb1edd76d64f247d8b22803284a4ab98ba3f63b9e6019814feadb343a765aedfd26b76e00fb8543463c5b6a04b81c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x958bd10d2f7d34ec832d71f9101572eeac62172a'
  at: 26431159
  is: ''
  says: the signed claim of transaction 0x307d9c80e8... runs again at the block before it
  for:
  - evidence-3
  - what
- id: sig-bad
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  data: '0x5a207a760000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000414e98fa74f9a741bbceac0760beb305981269afb1edd76d64f247d8b22803284a4ab98ba3f63b9e6019814feadb343a765aedfd26b76e00fb8543463c5b6a04b81c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x958bd10d2f7d34ec832d71f9101572eeac62172a'
  at: 26431159
  override:
    '0xa79289db22eb16013d8044a64050691f4f3261c1':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000d1e'
  reverts_with: Invalid signature
  says: the same signature is refused with Invalid signature once slot 10 holds 0x...0d1e
  for:
  - evidence-1
  - what
- id: nocode
  code: '0x8896201abdd464903bbdb860843f8cddb4bac4df'
  is: empty
  says: the claim signer holds no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x8896201abdd464903bbdb860843f8cddb4bac4df'
  is: 0
  says: the claim signer has sent no transaction
  for:
  - notes
- id: owner
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: owner()(address)
  is: '0xd127a3b1ef6ee2059f0d33ad7a735a2abe9a959b'
  says: the owner is 0xd127a3b1ef6ee2059f0d33ad7a735a2abe9a959b
  for:
  - action
  - justification
- id: safe
  call: '0xd127a3b1ef6ee2059f0d33ad7a735a2abe9a959b'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two of its three owners
  for:
  - action
- id: set-new
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: setClaimSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000d1e'
  from: '0xd127a3b1ef6ee2059f0d33ad7a735a2abe9a959b'
  is: ''
  says: the owner can set a new claim signer
  for:
  - action
  - justification
  - what
- id: set-other
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: setClaimSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000d1e'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
  - justification
- id: setter
  bytecode: '0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b'
  has: 600080a36001600160a01b03191617600a5500
  says: the setter emits ClaimSignerUpdated and writes slot 10
  for:
  - action
  - evidence-2
- id: direct
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: claim()()
  from: '0x825d28d5b4598737015bac57418a03008a1657fb'
  is: ''
  says: a holder with a claimable amount claims directly, with no signature
  for:
  - what
- id: claiming
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: claimingEnabled()(bool)
  is: true
  says: claiming is enabled at the block
  for:
  - what
- id: count
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: getClaimersCount()(uint256)
  is: 33
  says: the claimers list holds 33 addresses
  for:
  - what
- id: token
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: tksToken()(address)
  is: '0x420dbef020711832d0a210be37270efa8a1c00e4'
  says: the token it pays is 0x420dbef020711832d0a210be37270efa8a1c00e4
  for:
  - what
- id: held
  call: '0x420dbef020711832d0a210be37270efa8a1c00e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa79289db22eb16013d8044a64050691f4f3261c1'
  is: 80148889769999999990130000
  says: the vault holds about 80,148,889.77 TKS at the block
  for:
  - what
- id: platform
  call: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  fn: PLATFORM_NAME()(bytes)
  is: '0x546f6b656e4b69636b73746172746572'
  says: the code names its platform TokenKickstarter
  for:
  - name
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: realtx
  tx: '0x307d9c80e85fcfd66382e9178cc712ff8f5889f4373bda60865dcaf497513e9e'
  to: '0xa79289db22eb16013d8044a64050691f4f3261c1'
  ok: true
  says: a claimExact call carrying a signature succeeded on this vault
  for:
  - evidence-3
- id: gas
  bytecode: '0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b'
  has: 60015afa
  says: the recovery at address 1 is given all remaining gas
  for:
  - notes
- id: no1271
  bytecode: '0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no1271b
  bytecode: '0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a79289db, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TokenKickstarter 0xa79289db, an EIP-1967 proxy whose implementation 0x2e311692 is unverified: read
    from bytecode at the block. The two signed claim functions pay only when the signature recovers to the stored
    claim signer (slot 10), and the same real claimExact calldata reverts ''Invalid signature'' when that slot is
    overridden to another address; the signer is an EOA with no code, so a signer account that takes real code stops
    counting until the owner replaces it with setClaimSigner. The owner is a 2-of-3 Safe and the setter is owner-only.
    Nothing is locked: claim() pays a holder directly with no signature, and a holder''s claim succeeds at the block.
    INFORMATIONAL, PQ-17, impact liveness. Value shows $0 because TKS is not a priced token, though the vault holds
    80,148,889.77 TKS for 33 claimers; whose stays empty per the zero-value rule. Filed as a candidate because the
    implementation has no verified source. One fresh refuter read the card and agreed with no objection.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-bad reverts with Invalid signature once slot 10 changes while sig-ok succeeds, and setClaimSigner is onlyOwner, so the claim signer is required and the owner can rotate it before migrating."
  claims: "b9e542a6a8281c232ac2c5a76e8851347348109e253b9470c4ae152cf82130fd"
related: []
---

## What happens

The vault holds 80.1 million TKS and pays claims to 33 addresses. Its signed claims pay only when a signature recovers to the stored claim signer, an account with no code. If that account takes real code, they fail until the owner replaces it. Holders can still claim directly, without a signature.

## Evidence

- The [code](https://etherscan.io/address/0x2e311692d5cffc0c72ffc8b31a845707ccc17c0b#code) refuses a signed claim with "Invalid signature" once slot 10 holds another address.
- [Signer 0x8896...c4df](https://etherscan.io/address/0x8896201abdd464903bbdb860843f8cddb4bac4df) holds no code; only the owner can replace it, with setClaimSigner.
- A [signed claim of 100 TKS](https://etherscan.io/tx/0x307d9c80e85fcfd66382e9178cc712ff8f5889f4373bda60865dcaf497513e9e) succeeded on this vault.

## Reviewer notes

### Mechanism

The proxy 0xa79289db... runs the implementation 0x2e311692... (unverified, 9,663 bytes; UUPS, its upgradeToAndCall is onlyOwner). claim(uint256,uint256,bytes) (0x5eddd157) and claimExact(uint256,uint256,bytes) (0x5a207a76) require nonces[msg.sender] (slot 9) to equal the nonce argument, build a packed message from the claim (changing the amount breaks the signature), add the Ethereum signed-message prefix, recover with the precompile at address 1 through OpenZeppelin ECDSA (all gas forwarded, the STATICCALL at 0x2470), and require the recovered address to equal claimSigner in slot 10; otherwise they revert 'Invalid signature'. A zero recovery reverts with ECDSAInvalidSignature. claim() (0x4e71d92d) pays claimable minus claimed to msg.sender with no signature, and claimTo (0xa6f15a37) is for the owner or an authorized provider. setClaimSigner(address) (0xfed80d43) is onlyOwner and writes slot 10.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the STATICCALL to address 1 is given GAS, all remaining gas (bytecode 60015afa), so nothing fails on activation day with nobody migrating.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the runtime code, so a signer with real code is never asked.
- Ruled out: an unset or dead signer: slot 10 holds 0x8896201abdd464903bbdb860843f8cddb4bac4df, which holds no code and has sent no transaction, so its key is live.
- Ruled out: a locked exit: claim() from a holder of 859.53 TKS succeeds at the block with no signature, so the signer's migration locks no holder's funds.
- Ruled out: an implementation used alone: this proxy holds 80.1 million TKS, claiming is enabled and 33 addresses have a claimable amount.
- Ruled out: a sender's gas limit: the dossier holds no replay of this address, so nothing here shows a transaction failing on its own gas limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
