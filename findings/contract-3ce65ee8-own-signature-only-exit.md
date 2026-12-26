---
id: contract-3ce65ee8-own-signature-only-exit
format: 2
title: EverBridge's claims pay only on the user's signature, when the vault pays at all
status: candidate
severity: INFORMATIONAL
justification: 'The bridge admin sends each claim and earns nothing, so a user with real code cannot vouch in it and is not paid.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  project: everrise
  code: bytecode
  code_url: https://etherscan.io/address/0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x441b1ce180807ea4a9b41f35e9236ebce4c68adc'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell the team the vault's admin can reopen the claim path; users then claim from an account without code,
  or keep an EIP-7702 delegation.
evidence_level: bytecode
checks:
- id: auth
  from: '0x000000000000000000000000000000000000d34d'
  reverts_with: '0xf0193aaa'
  says: a claim submitted by an address other than the stored bridge admin reverts with the authorisation error
  data: '0xc1a2d670000000000000000000000000000000000000000000000000000000000000d34d000000000000000000000000000000000000000000000000000000000000d34d0000000000000000000000000000000000000000000a83833b4614c407740000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000045249534500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002063643737656630663930643136313362313633306230666463376135366231340000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  call: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  for:
  - what
- id: sig
  from: '0x0dd4a86077dc53d5e4eae6332cb3c5576da51281'
  reverts_with: '0x383990ce000000000000000000000000000000000000000000000000000000000000006000000000000000000000000036b40e8c84bad2db01d698851d21e884d764e52c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000206364373765663066393064313631336231363330623066646337613536623134'
  says: from the bridge admin with a valid signature made by a different key, the claim reverts with the signer-mismatch
    error naming the user
  data: '0xc1a2d67000000000000000000000000036b40e8c84bad2db01d698851d21e884d764e52c00000000000000000000000036b40e8c84bad2db01d698851d21e884d764e52c0000000000000000000000000000000000000000000a83833b4614c40774000000000000000000000000000000000000000000000000000000000000000f120700000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000045249534500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002063643737656630663930643136313362313633306230666463376135366231340000000000000000000000000000000000000000000000000000000000000041c118bfb508ebdd9e9f17d0f93e3bd11e3363d6a5bcfce898a1e6230b269db3f8521186e3a42ff780131bf9ffc3b091fc56385dfb54e7f9d176eefd06a17bf42e1d'
  call: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: realclaim
  tx: '0x3d657dc7a360e333cd8bb29c82d38804b35bd6675a34ce68c030ea410f9d0895'
  to: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  ok: true
  says: the recorded claim from the bridge admin, carrying the user's signature, succeeded and paid the vault's
    tokens to that user
  for:
  - evidence-2
  - what
  - whose
- id: eip191
  bytecode: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the code hashes each claim with the EIP-191 personal-message prefix before recovery
  for:
  - evidence-1
- id: recover
  bytecode: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  has: 60019060a0016020604051602081039080840390855afa158015
  says: the code calls the signature-recovery precompile (address 1) with all remaining gas and reverts if that
    call fails
  for:
  - evidence-1
  - what
- id: mismatch
  bytecode: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  has: 631c1cc86760e11b
  says: the runtime code builds the custom signer-mismatch error the claim reverts with, at both payout paths
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: nonce
  bytecode: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  has: 7472616e7366657220616c72656164792070726f636573736564000000000000
  says: each claim marks a per-user nonce, so a claim cannot be replayed
  for:
  - notes
- id: payout
  bytecode: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  has: 63beabacc8
  says: the claim pays out through a transfer call on the vault contract
  for:
  - evidence-2
  - what
  - whose
- id: no-erc1271
  says: no ERC-1271 signature check exists in the runtime code
  selector: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  fn: isValidSignature(bytes32,bytes) (0x1626ba7e)
  absent: true
  for:
  - notes
- id: tokens-rise
  call: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  data: '0x04c2320b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000045249534500000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000c17c30e98541188614df99239cabd40280810ca300000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000108b2a2c28029094000000'
  says: the bridge's registered RISE token is the EverRise token 0xc17c30e98541188614df99239cabd40280810ca3, with
    a minimum and a maximum claim size
  for:
  - project
- id: token-name
  call: '0xc17c30e98541188614df99239cabd40280810ca3'
  fn: name()(string)
  is: EverRise
  says: the registered RISE token's own name is EverRise
  for:
  - project
- id: vault-link
  call: '0xc17c30e98541188614df99239cabd40280810ca3'
  fn: everBridgeVault()(address)
  is: '0x7d92730c33032e2770966c4912b3c9917995dc4e'
  says: the RISE token names this bridge's vault as its EverBridge vault
  for:
  - evidence-2
  - whose
- id: vault-admin
  call: '0x7d92730c33032e2770966c4912b3c9917995dc4e'
  fn: owner()(address)
  is: '0xcd3cc9adb7c3b76c2a69f0a0703aac77c24f6035'
  says: the vault answers to its own admin contract, not to this bridge
  for:
  - notes
- id: ownerpath
  call: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  data: '0x27f8b9760000000000000000000000000000000000000000000000000000000000000001'
  from: '0x441b1ce180807ea4a9b41f35e9236ebce4c68adc'
  reverts_with: 'Ownable: caller is not the Vault Admin'
  says: the owner's function that pulls tokens from the vault reverts even when the bridge's owner calls it
  for:
  - notes
- id: team-ref
  ref: https://github.com/everrise-ecosystem/everrise-v3-contracts/blob/914249b04acf0ccf4f07e1d107d87daa8740eb38/README.md
  says: EverRise's own repository, at this commit, names the team and its RISE token; this contract registers that
    token
  for:
  - project
- id: vault-guard
  call: '0x7d92730c33032e2770966c4912b3c9917995dc4e'
  data: '0xbeabacc8000000000000000000000000c17c30e98541188614df99239cabd40280810ca300000000000000000000000036b40e8c84bad2db01d698851d21e884d764e52c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd'
  reverts_with: 'Ownable: caller is not the Vault Admin'
  says: the vault's transfer, the claim's payout call, reverts with its admin error when the bridge calls it at
    the pinned block
  for:
  - action
  - justification
  - what
- id: vault-empty
  call: '0xc17c30e98541188614df99239cabd40280810ca3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d92730c33032e2770966c4912b3c9917995dc4e'
  is: 0
  says: the vault holds no RISE at the pinned block
  for:
  - justification
  - what
  - notes
- id: admin-eoa
  code: '0xcd3cc9adb7c3b76c2a69f0a0703aac77c24f6035'
  is: empty
  says: 'the vault''s owner and transfer-guard address has no code: an EOA holds it and can restore the bridge''s
    admission'
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ce65ee8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the code does not pay the named user at the pinned block - the claim''s payout call goes
    to the vault''s transfer, which reverts ''Ownable: caller is not the Vault Admin'' when the bridge calls it;
    it paid the sampled claim at block 25,877,601, before the vault''s admin moved off the bridge - the card should
    say the payout path is closed at the block.; justification: claims paying only on the user''s signature is not
    the state at the block - no claim pays, signature valid or not, and the vault (the card was edited after this
    answer)'
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EverBridge, unverified code judged from a decompilation and bytecode at the block: the bridge admin
    submits each payout claim and the code pays the named user only on that user''s own signature, with no ERC-1271
    path. PQ-16, INFORMATIONAL migration notice, unfixed: no-vouch (the admin sends the claim, so the user''s code
    cannot have run first). Correction from the refuter, which 15 re-run checks back: the author''s draft presented
    the payout path as live, but at the pinned block the vault that pays claims refuses the bridge''s calls (its
    admin moved off the bridge after the sampled claim of block 25877601) and holds none of the token, so no claim
    pays, signature valid or not; the card now states the closure, anchors its evidence at the earlier block, and
    its action tells the team the vault''s live admin can reopen the path. impact stays liveness while the vault
    holds nothing. Open: the exact signed-message layout (proved behaviourally: the recorded claim succeeded and
    a different key''s valid signature reverts with the signer-mismatch error).'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The sender gate, the behavioural signature probes and the vault's refusal with its empty balance settle the corrected card, closure stated."
  claims: "51b613e8cefc5ea795a615105bdb1ee15645920df2c408df2ff2cb0593657851"
- who: "skylenet:T-01a29f53-7e13-7620-a29b-eccc64596a0a, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The admin-sent claim recovers against the named user (sig probe); the vault holds no RISE (vault-empty) and refuses the bridge (vault-guard), so no claim pays: liveness, not funds-locked"
  claims: "b9a8ee768616c4b85a2f975e8d73eeb3b408249a29b87b49ef0619d2912ffb62"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The bridge admin sends the call and earns nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "8c38cb05efc70da96681663ae7af14dba36e887ee8e82cf0a5367bbe22323c87"
related: []
---

## What happens

The bridge admin submits each payout claim and earns nothing by it; the code pays the named user only on that user's own signature. At the block the vault refuses the bridge's calls and holds no token. If the admin restores it, an account with real code could not be paid.

## Evidence

- The [bridge-in code](https://etherscan.io/address/0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd) recovers each claim's signature and reverts unless it matches the user the call names.
- A [claim from the bridge admin](https://etherscan.io/tx/0x3d657dc7a360e333cd8bb29c82d38804b35bd6675a34ce68c030ea410f9d0895) paid the vault's tokens to the user named in the call, while the vault still admitted the bridge.
- A [claim signed by a different key](https://etherscan.io/address/0x3ce65ee812d2ef381f3a62d22fc1c781405b06cd) reverts with a signer-mismatch error naming the user.

## Reviewer notes

### Mechanism

transferInByEverBridge (selector 0xc1a2d670) requires msg.sender to equal the address stored in slot 7 (set by setBridgeAdmin; at the pinned block 0x0dd4a86077dc53d5e4eae6332cb3c5576da51281); other callers revert with custom error 0xf0193aaa. It then checks the amount against the named token's stored minimum and maximum, reverting 'Amount is outside of the allowed range.'. It then abi-encodes a message that includes the chain id and this contract's address, hashes it, wraps it in the EIP-191 personal-message prefix (the constant is at code offset 0x1f5d), and recovers the signer with a staticcall to precompile 1 that forwards all remaining gas (code offset 0x1fee). Right after the recovery it masks and compares the recovered address with a user address from the call and reverts with custom error 0x383990ce(user, 0, transferId) on mismatch (error constant 0x1c1cc867 at code offset 0x13f9; the same comparison appears in the native-coin path at 0x20d3). Only then does it check the per-user nonce mapping (the processedNonces getter, slot 3), reverting 'transfer already processed', marks the nonce, and pays out with a transfer call on the vault 0x7D92730C33032e2770966C4912b3c9917995dC4E, which the RISE token itself names as its EverBridge vault; the recorded claim at block 25,877,601 moved the vault's RISE to the user. nativeTransferInByEverBridge, the only other user-reachable function that pays out, carries the same recovery and comparison; every other function is owner-gated. Only the bridge admin can send transferInByEverBridge, and the code pays only the named user, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The signer-mismatch comparison sits between the recovery and the replay guard, so the reverts observed with a foreign signature come from the signature comparison, not the nonce check.
- Ruled out: The owner's token-moving functions do not pay a named user: pulling tokens from the vault reverts because the vault answers to a different admin (0xCD3cC9adB7c3B76c2a69F0A0703aaC77c24F6035), and the other owner functions only change settings or move tokens between this contract and the vault.
- Ruled out: In the recorded claim both address arguments carried the same user, who was also paid.
- Ruled out: Funds locked: the vault holds no RISE and refuses the bridge's payout at the block; impact liveness.
- Ruled out: A live payout path: the vault's admin moved off the bridge after the claim of block 25877601, so the path is shut at the block; a live admin can restart it.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: impact set to liveness, as the reader's note said (#4623).
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: the bridge admin sends the call and earns nothing, so it stays no-vouch.
