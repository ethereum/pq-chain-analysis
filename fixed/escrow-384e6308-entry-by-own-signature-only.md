---
id: escrow-384e6308-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code cannot open an escrow themselves
status: confirmed
severity: INFORMATIONAL
justification: Only the user's own signature is lost; the backend signer can sign its offers instead and nothing
  it holds is affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x384e6308d797c02db0db1fb85789e26dc94719cb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4218d5fea05020213f1a1284f3625f6d7ac5c092'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 346
impact: liveness
action: Sign the offer for any user whose account takes real code, and tell users to ask before they migrate.
evidence_level: source
checks:
- id: recover
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: contracts/Escrow.sol
  line: 640
  has: address recovered712 = digest.recover(signature);
  says: the offer digest is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: contracts/Escrow.sol
  lines:
  - 641
  - 645
  has: bool ok = recovered712 == user; if (!ok && signer != address(0)) { ok = recovered712 == signer; } if (!ok)
    revert BadSignature();
  says: the recovered address must be the offer's user or the stored signer
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: caller
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: contracts/Escrow.sol
  line: 571
  has: if (offer.user != msg.sender) revert NotUser();
  says: only the offer's own user may send the creating call
  for:
  - evidence-1
  - what
- id: set-signer
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: contracts/Escrow.sol
  lines:
  - 259
  - 264
  has: function setSigner(address s) external onlyOwner {
  says: the owner replaces the stored offer signer
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  fn: owner()(address)
  is: '0x4218d5fea05020213f1a1284f3625f6d7ac5c092'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - what
- id: owner-live
  nonce: '0x4218d5fea05020213f1a1284f3625f6d7ac5c092'
  min: 1
  says: the owner has sent transactions, so it can act
  for:
  - action
- id: signer
  call: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  fn: signer()(address)
  is: '0x46f300cc7b52d10f70fce088b70d9d437a0941ae'
  says: the stored signer is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x46f300cc7b52d10f70fce088b70d9d437a0941ae'
  is: delegation
  says: the signer holds a delegation, not real code
  for:
  - evidence-2
- id: sender-code
  code: '0xbb7e8eeae4c59c4875e5bbfc7f99ca33fd01a485'
  is: delegation
  says: the account that sent the creation holds a delegation
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check to ask a signer contract
  for:
  - what
- id: empty
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }
  says: a recovery that returns nothing counts as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: an invalid recovery reverts the whole call
  for:
  - justification
  - what
- id: purpose
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: contracts/Escrow.sol
  line: 49
  has: Holds LNQ deposits for provider jobs and settles earned provider payments.
  says: the contract holds LNQ deposits for provider jobs
  for:
  - what
- id: deposit
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: contracts/Escrow.sol
  line: 293
  has: _safeTransferFrom(msg.sender, address(this), amount);
  says: the user's own tokens fund the escrow
  for:
  - what
  - whose
- id: exit
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: contracts/Escrow.sol
  lines:
  - 444
  - 451
  has: if (msg.sender != e.user) revert NotUser();
  says: a funded escrow is cancelled by the user's own call, with no signature
  for:
  - justification
- id: refund
  source: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  file: contracts/Escrow.sol
  line: 451
  has: _safeTransferExact(e.user, refund);
  says: the unused deposit returns to the user
  for:
  - justification
  - whose
- id: balance
  call: '0xd4f4d0a10bcae123bb6655e8fe93a30d01eebd04'
  fn: balanceOf(address)(uint256)
  args:
  - '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  is: 104821801096104701455151
  says: the escrow holds 104,821.8 LNQ of user deposits at the block
  for:
  - what
  - whose
- id: paused
  call: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: allocator
  call: '0xf3345642e12a08015d35771f0068b4fe8c620d03'
  fn: allocators(address)(bool)
  args:
  - '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  is: true
  says: the registry lists this escrow as an allocator
  for:
  - what
- id: tx-create
  tx: '0x6bee8643071dfd1b468c88c6e6d67cb24dfa597c91d4d526dffbccf8213b944b'
  to: '0x384e6308d797c02db0db1fb85789e26dc94719cb'
  ok: true
  says: a real creation call to this escrow succeeded
  for:
  - evidence-3
- id: replay-8151
  replay: '0x6bee8643071dfd1b468c88c6e6d67cb24dfa597c91d4d526dffbccf8213b944b'
  run: eip8151
  ok: true
  says: the same creation still succeeds with the change
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-384e6308, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Escrow 0x384e6308: createAndFund is the only way to open an escrow; it requires offer.user == msg.sender
    (line 571) and _verifyOfferSignature recovers with ECDSA (640) against the offer''s user (641) or the stored
    backend signer (642-645), with no ERC-1271. An account with real code loses only its own signature: the owner-set
    signer (0x46f300cc, set by setSigner, owner 0x4218d5fe live at nonce 408) can sign the offer for any user, and
    a funded escrow is cancelled by the user''s own direct call (444-451). The signer and the replay''s sender both
    hold EIP-7702 delegations, so the change does not break the replay. INFORMATIONAL, PQ-21: the act stays open
    through the backend signer, so this is a notice, not a lock. No corrections to the author''s draft.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified Escrow: createAndFund requires offer.user == msg.sender and recovers the offer with ECDSA against the user or the owner-set backend signer, no ERC-1271; an account with real code loses only its own signature because the signer can sign for it and a funded escrow is cancelled by the user's own call. INFORMATIONAL PQ-21."
  claims: "3b74c78b8218d8371ac99dfe255f3f749489c8e3144983ac2fd5bf67d77b400d"
related: []
---

## What happens

This escrow holds users' LNQ deposits for computing jobs; a user opens one by sending a signed offer from its own address. The offer must recover to that address or to the backend signer the owner set, so an account with real code needs that signer; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x384e6308d797c02db0db1fb85789e26dc94719cb#code) recovers each offer with ECDSA and accepts the caller's address or the stored signer; it rejects any other caller.
- The [owner](https://etherscan.io/address/0x4218d5fea05020213f1a1284f3625f6d7ac5c092) sets the [signer](https://etherscan.io/address/0x46f300cc7b52d10f70fce088b70d9d437a0941ae); an offer it signs passes for any user.
- A [recent creation](https://etherscan.io/tx/0x6bee8643071dfd1b468c88c6e6d67cb24dfa597c91d4d526dffbccf8213b944b) by an account that holds a delegation still succeeds with the change.

## Reviewer notes

### Mechanism

createAndFund (contracts/Escrow.sol, lines 282-299) is the only function that makes an escrow: it calls _createEscrow (570-637), which requires offer.user == msg.sender (571) and then _verifyOfferSignature (597). That function (639-646) takes digest.recover(signature) with ECDSA and no ERC-1271 call, and accepts it when the recovered address is the offer's user (641) or, failing that, the stored signer (642-644) that setSigner (260, onlyOwner) replaces. Under EIP-8151 ecrecover returns nothing for a recovered account with real code; OpenZeppelin turns that into InvalidSignature (ECDSA.sol 148-151) and reverts (170-173), so a user whose account has real code cannot pass with its own signature. It must still send the call itself (571), so it can enter only with a signature by the stored signer. Every other function (fund, startJob, renew, cancel, expire, finalize, withdraw, cancelStarted) acts on an existing id by direct call with a msg.sender check and no signature, so what a user already holds is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _verifyOfferSignature only calls digest.recover (line 640); the isValidSignature selector is absent from the runtime code, so a signer contract is never asked.
- Ruled out: Another creation path: I read the whole verified source; _createEscrow is called once, from createAndFund (line 285), and no function creates an escrow from the caller without a signature.
- Ruled out: A fixed gas amount: the recovery forwards all gas to the precompile, and the replay of 0x6bee8643... succeeds in both the today and the eip8151 runs, so nothing fails at activation by itself.
- Ruled out: A 7702 delegation as the broken case: the replay's sender holds a delegation to 0x63c0c19a... and its createAndFund call still succeeds under the change, so delegated accounts keep entering.
- Ruled out: Path closed for good: paused() is false, the registry's allocators(this) is true, and a real creation succeeded at block 26,405,587, so the entry is open at the block.
- Ruled out: The stored signer as a full exception: it lets any user enter with the team's signature, but not with the account's own; the card states this rather than calling the entry closed.
- Ruled out: A duplicate of the filed rotate-signer card: that card says the recovered address is compared with the stored signer, while line 641 compares it with the offer's user, so the two cards describe different paths.
- Ruled out: A figure from another address: the balance check reads this address's own LNQ balance, 104,821.8 LNQ at the block; LNQ is unpriced, so the header shows $0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
