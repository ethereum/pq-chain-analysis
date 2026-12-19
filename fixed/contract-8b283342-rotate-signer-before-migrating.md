---
id: contract-8b283342-rotate-signer-before-migrating
format: 2
title: BopAmm's id-2 signed updates stop if this vault's signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin, a live account, can add a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  code: decompiled
  code_url: code/0x78500c165e6e18afc4cafa9f2117fb4af567273c265a390e8bf28f1200d7f12e.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x8687b08b3db0bbedca02d8c6a4c28aa5094393ad'
value:
  usd: 47668
  whose: operator
  basis: held
activity:
  txs_90d: 47829
impact: liveness
action: Add a new signer with the admin function 0xeb12d61e before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: len
  bytecode: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  has: 60418303610e9257
  says: isValidSignature answers no unless the signature is exactly 65 bytes
  for:
  - what
- id: rec
  bytecode: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  has: 82805260015afa156108cd57
  says: it clears memory 0 and calls the ecrecover precompile at address 1 with GAS
  for:
  - evidence-1
  - what
- id: signer-map
  bytecode: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  has: 73ffffffffffffffffffffffffffffffffffffffff5f51165f52600360205260ff60405f20541615610e0e577f1626ba7e
  says: it returns 0x1626ba7e only if the recovered address is marked in the signer map, slot 3
  for:
  - evidence-1
  - justification
  - what
- id: no-address
  call: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  data: '0x1626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature that recovers no address gets the answer 0xffffffff, not a revert
  for:
  - evidence-1
  - what
- id: rotate
  bytecode: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  has: 610231610f56565b1680156101b557805f52600360205260ff60405f205416610284575f52600360205260405f206001
  says: 0xeb12d61e passes the admin check, then marks a nonzero new address as a signer in slot 3
  for:
  - action
  - justification
  - what
- id: admin-gate
  bytecode: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  has: 73ffffffffffffffffffffffffffffffffffffffff5f541633036
  says: the admin check compares the caller with the address in slot 0
  for:
  - notes
- id: rotate-call
  call: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  data: '0xeb12d61e0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x8687b08b3db0bbedca02d8c6a4c28aa5094393ad'
  is: 0x
  says: the admin can add a new signer at the block
  for:
  - action
  - justification
  - what
- id: admin
  storage: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  slot: '0x0'
  is: '0x0000000000000000000000008687b08b3db0bbedca02d8c6a4c28aa5094393ad'
  says: the admin in slot 0 is 0x8687b08b3db0bbedca02d8c6a4c28aa5094393ad
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: admin-nonce
  nonce: '0x8687b08b3db0bbedca02d8c6a4c28aa5094393ad'
  is: 120
  says: the admin has nonce 120
  for:
  - action
  - justification
- id: admin-code
  code: '0x8687b08b3db0bbedca02d8c6a4c28aa5094393ad'
  is: empty
  says: the admin account has no code
  for:
  - notes
- id: is-signer
  call: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  data: '0x7df73e27000000000000000000000000250cac2d6a2828225c51bd99a8789c9cb8695de1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x250cac2d6a2828225c51bd99a8789c9cb8695de1 is marked as a signer
  for:
  - evidence-3
- id: signer-code
  code: '0x250cac2d6a2828225c51bd99a8789c9cb8695de1'
  is: empty
  says: the signer account has no code
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0x250cac2d6a2828225c51bd99a8789c9cb8695de1'
  is: 21
  says: the signer has nonce 21
  for:
  - notes
- id: withdraw
  call: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  data: '0x1f9119b0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000008687b08b3db0bbedca02d8c6a4c28aa5094393ad0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8687b08b3db0bbedca02d8c6a4c28aa5094393ad'
  is: 0x
  says: the admin can move the vault's WETH out without a signature
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  is: '0'
  says: the vault holds no ETH
  for:
  - notes
- id: pending
  storage: '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no pending admin is set in slot 1
  for:
  - notes
- id: reg-branch
  source: '0xda7afeed021eafc1c1af9c362de477dad0396b81'
  file: src/PrioUpdateRegistry.sol
  line: 250
  has: if (u.signer == u.target) {
  says: an update whose signer is its target takes the ERC-1271 branch
  for:
  - evidence-2
  - what
- id: reg-1271
  source: '0xda7afeed021eafc1c1af9c362de477dad0396b81'
  file: src/PrioUpdateRegistry.sol
  line: 251
  has: SignatureCheckerLib.isValidERC1271SignatureNowCalldata(u.target, digest, u.signature)
  says: the registry asks the target itself through ERC-1271
  for:
  - evidence-2
  - what
- id: reg-revert
  source: '0xda7afeed021eafc1c1af9c362de477dad0396b81'
  file: src/PrioUpdateRegistry.sol
  line: 252
  has: revert NotAuthorized();
  says: a no from the target reverts the batch with NotAuthorized
  for:
  - evidence-2
  - what
- id: lib-1271
  source: '0xda7afeed021eafc1c1af9c362de477dad0396b81'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 250
  - 251
  has: isValid := and(eq(mload(d), f), isValid)
  says: the answer counts only if the call succeeds and returns 0x1626ba7e
  for:
  - evidence-2
  - what
- id: update-tx
  tx: '0xaf5f4bda600e6e723d8bc85e783abf39b26eeea04b640e225a83e609495f9ed6'
  to: '0xda7afeed021eafc1c1af9c362de477dad0396b81'
  ok: true
  says: a relayed update for BopAmm, signed as BopAmm, went through PrioUpdateRegistry
  for:
  - what
- id: bop-name
  bytecode: '0xb09999a44e3240193193be9dd99cc73c8cc945a6'
  has: 426f70416d6d
  says: 0xb09999a4...45a6 carries the EIP-712 name BopAmm in its code
  for:
  - what
- id: bop-no-addupdater
  selector: '0xb09999a44e3240193193be9dd99cc73c8cc945a6'
  fn: addUpdater(address)
  absent: true
  says: BopAmm's code has no addUpdater selector
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b2833425d751c1fbfb5c6d43d209ff9b366439e'
  is: '17618396895316681981'
  says: the vault holds 17.618396895316681981 WETH
  for:
  - notes
- id: bop-validator-path
  bytecode: '0xb09999a44e3240193193be9dd99cc73c8cc945a6'
  has: 60ff8251168752600660205260018060a01b03604088205416918215611d1a57608081015160ff16600103611cd257
  says: BopAmm loads each entry id's validator from its slot-6 map and asks it by ERC-1271
  for:
  - what
- id: bop-id1
  storage: '0xb09999a44e3240193193be9dd99cc73c8cc945a6'
  slot: '0x3e5fec24aa4dc4e5aee2e025e51e1392c72a2500577559fae9665c6d52bd6a31'
  is: '0x0000000000000000000000006f7a3714d7fc266e3e84067ac31e7b1a3be18060'
  says: id 1's validator is another address
  for:
  - notes
- id: bop-id2
  storage: '0xb09999a44e3240193193be9dd99cc73c8cc945a6'
  slot: '0x8819ef417987f8ae7a81f42cdfb18815282fe989326fbff903d13cf0e03ace29'
  is: '0x0000000000000000000000008b2833425d751c1fbfb5c6d43d209ff9b366439e'
  says: this contract is BopAmm's validator for id 2
  for:
  - what
- id: bop-id7
  storage: '0xb09999a44e3240193193be9dd99cc73c8cc945a6'
  slot: '0x4ced6d0d36392b04cc5d8761b1327b3bbba6e1089c77f60a9a9ca18e05e4f00e'
  is: '0x0000000000000000000000006aa28e266cd3031e4b4c4309cb25f7126c8e3bb8'
  says: id 7's validator is another address
  for:
  - notes
- id: bop-id8
  storage: '0xb09999a44e3240193193be9dd99cc73c8cc945a6'
  slot: '0xb8d683c9d414f481826f3e7fe14b3ac6ae8c73450778287390c4bb8cb9f2e80b'
  is: '0x000000000000000000000000b5378cf59f35e6e8bf5679ec6c22d1c5ff912433'
  says: id 8's validator is another address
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
- who: r-8b283342-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''BopAmm''s signed updates stop'' overstates. BopAmm checks each entry against its id''s
    validator (write-once slot-6 map: id 1 0x6f7a...8060, id 2 this contract, id 7 0x6aa2...3bb8, id 8 0xb537...2433);
    only id-2 entries depend on this contract. Say ''BopAmm''s signed updates carrying its id-2 entry stop if this
    vault''s signer moves to real code'', and the same scope in what-1 (''BopAmm uses it as the validator of its
    id-2 entries''). (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault (bytecode; candidate) whose isValidSignature answers yes only for a 65-byte
    ECDSA signature recovering to a signer in its slot-3 map (one, 0x250c...5de1, no code); the live admin 0x8687...93ad
    can add/remove signers. BopAmm 0xb099...45a6 uses it as validator of its id-2 entries, asked by PrioUpdateRegistry
    0xda7a...6b81 (lines 250-252): those signed updates revert NotAuthorized if the signer migrates, until a new
    signer is added; BopAmm cannot re-point id 2. Holdings leave by admin calls without signatures (operator). Re-rated
    LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected twice (caller unnamed; then title scope); the author
    named the caller, the reader scoped title and what to id-2 entries with the refuter''s checks and resubmitted
    ACCEPTED.'
related: []
---

## What happens

This vault answers ERC-1271 yes only for an ECDSA signature of a signer its admin stored; BopAmm uses it as validator for its id-2 update entries. If that signer's account takes real code (not an EIP-7702 delegation), updates with an id-2 entry revert NotAuthorized until the admin adds a signer.

## Evidence

- [Runtime code](https://etherscan.io/address/0x8b2833425d751c1fbfb5c6d43d209ff9b366439e#code): isValidSignature returns 0x1626ba7e only when the recovered address is a stored signer.
- [PrioUpdateRegistry](https://etherscan.io/address/0xda7afeed021eafc1c1af9c362de477dad0396b81#code) reverts NotAuthorized when a target signing its own update answers no.
- [The signer](https://etherscan.io/address/0x250cac2d6a2828225c51bd99a8789c9cb8695de1) has no code; the vault's tokens leave by admin calls with no signature, so none depends on the answer.

## Reviewer notes

### Mechanism

Unverified code, read from my own disassembly with the decompiler as a lead. isValidSignature(bytes32,bytes) (0x1626ba7e) returns 0xffffffff unless the signature is 65 bytes, s is in the lower half and v is 27 or 28; it clears memory 0, calls the precompile (STATICCALL to address 1 with GAS) and returns 0x1626ba7e only if the slot-3 signer map marks the address read back; a recovery that returns nothing reads zero, never a signer, so the answer is 0xffffffff. 0xeb12d61e adds and 0x0e316ab7 removes a signer, both only for the admin in slot 0, 0x8687b08b3db0bbedca02d8c6a4c28aa5094393ad (no code, nonce 120); the pending-admin slot 1 is zero. PrioUpdateRegistry.batchUpdateStateWithSignature (lines 241-259) checks an update whose signer is its target by ERC-1271 on the target (Solady, lines 234-252: a revert or a wrong value is false) and reverts NotAuthorized. In tx 0xaf5f4bda the target and signer are BopAmm 0xb09999a44e3240193193be9dd99cc73c8cc945a6. Replaying BopAmm.isValidSignature with that update's digest and signature at block 26,344,001 returns 0x1626ba7e; with this vault's code overridden to answer 0xffffffff it reverts 0x8baa579f, so BopAmm asks this vault. The vault moves tokens by 0x078d3b79 (stored spender), 0x1f9119b0 (admin) and 0xda3e3397 (admin approval), none with a signature; it holds 17.618396895316681981 WETH, 8,276.643317 USDC, 7,607.969352 USDT and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct route for the signer: 0x250cac2d6a2828225c51bd99a8789c9cb8695de1 is neither the admin nor a stored spender, and the vault has no call that would let it act without a signature, so this is not the signed-shortcut notice.
- Ruled out: a code-first or ERC-1271 check of the signer: the vault only recovers with ECDSA and reads its signer map.
- Ruled out: other routes for BopAmm's updates: the registry also accepts updates from updaters a target registers (lines 179-181, 255-256); 0x75d09fbc52e567f0d52179e2eb67abcfcd1262d0, 0x250cac2d6a2828225c51bd99a8789c9cb8695de1 and this vault are not updaters for BopAmm, and BopAmm's code has no addUpdater selector.
- Ruled out: a lock of the vault's funds: the admin's 0x1f9119b0 moves tokens out without any signature (a call from the admin succeeds).
- Ruled out: the old card's statement that a replay with code at the signer reverts: this dossier lists no replay for this code, so nothing here cites one.
- Ruled out: verified source: none on Etherscan or Sourcify for this vault or BopAmm.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
