---
id: fundraisingdiamond-faf8eb28-signer-upgrade-only
format: 2
title: Fundraising diamond actions stop when a validator key takes real code
status: confirmed
severity: HIGH
justification: "If the validator's account takes real code, escrowed payouts stay locked unless the live owner changes the diamond."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  name: FundraisingDiamond
  project: angelblock
  label: 'AngelBlock: fundraising diamond'
  code: verified
  code_url: https://etherscan.io/address/0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51#code
  copies: 1
  admin: '0x7e4f70ee70445392e980341f5637555a698c1fbd'
  upgradeable: "yes"
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Pay out the escrow and the startup's pending claim, and wire replaceable validator keys, before the key's
  account takes real code.
evidence_level: source
checks:
- id: dispatch
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xfe599cdb'
  is: '0x95923f57b5a27cb02770d18e3f4f1b31f5a5ee22'
  says: the signed invest function is wired to its facet at the block
  for:
  - notes
- id: dispatchclaim
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x2bbf2b47'
  is: '0x26355bc41b1f04c73955a07041b753341830b15c'
  says: the signed rejected-claim function is wired to its facet at the block
  for:
  - notes
- id: oldcut
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xc4090f55'
  is: '0x0000000000000000000000000000000000000000'
  says: 'the previous createRaise selector resolves to no facet: the facet set was replaced before the block'
  for:
  - notes
- id: norole
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x2f2ff15d'
  is: '0x0000000000000000000000000000000000000000'
  says: 'no facet answers grantRole: a wired call cannot change the validator role'
  for:
  - justification
  - what
- id: norole2
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xd547741f'
  is: '0x0000000000000000000000000000000000000000'
  says: 'no facet answers revokeRole either: only a facet change can alter the role'
  for:
  - what
- id: owner
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: owner()(address)
  is: '0x7e4f70ee70445392e980341f5637555a698c1fbd'
  says: the diamond owner at the block, who can change the facet set, as the tool's facts read
  for:
  - action
- id: sigcheck
  source: '0x95923f57b5a27cb02770d18e3f4f1b31f5a5ee22'
  file: SignatureService.sol
  lines:
  - 46
  - 50
  has: LibAccessControl.hasRole(AccessTypes.SIGNER_ROLE, signer_)
  says: every signed action requires the recovered address to hold the diamond's stored validator role
  for:
  - evidence-1
  - justification
  - what
- id: ecdsaonly
  source: '0x95923f57b5a27cb02770d18e3f4f1b31f5a5ee22'
  file: ECDSA.sol
  lines:
  - 150
  - 153
  has: address signer = ecrecover(hash, v, r, s);
  says: the role check runs on a plain ecrecover recovery, with no wallet-signature path beside it
  for:
  - evidence-1
  - what
- id: rolehash
  source: '0x95923f57b5a27cb02770d18e3f4f1b31f5a5ee22'
  file: AccessTypes.sol
  line: 27
  has: SIGNER_ROLE = keccak256("IS SIGNER")
  says: the validator role is a stored set named by a constant, not an address fixed in code
  for:
  - notes
- id: investsig
  source: '0x95923f57b5a27cb02770d18e3f4f1b31f5a5ee22'
  file: InvestorRaiseFacet.sol
  lines:
  - 68
  - 70
  has: SignatureService.verifySignature(_message, _v, _r, _s);
  says: investing requires the validator cosignature over the request
  for:
  - evidence-2
- id: investsender
  source: '0x95923f57b5a27cb02770d18e3f4f1b31f5a5ee22'
  file: InvestorRaiseFacet.sol
  lines:
  - 71
  - 72
  has: BaseAssetService.collectBaseAsset(raiseId_, sender_, _request.investment);
  says: 'the investment is collected from the caller: users send the transactions that run the check'
  for:
  - evidence-2
  - what
- id: claimsig
  source: '0x26355bc41b1f04c73955a07041b753341830b15c'
  file: InvestorClaimRejectedFacet.sol
  lines:
  - 89
  - 91
  has: SignatureService.verifySignature(_message, _v, _r, _s);
  says: rejected-claim refunds require the same validator cosignature
  for:
  - notes
- id: cutgate
  source: '0xe7e4e73aac74d4dfb8995166963e39336b71f91b'
  file: DiamondCutFacet.sol
  lines:
  - 32
  - 34
  has: LibDiamond.enforceIsContractOwner();
  says: changing the facet set, the only way to wire role management, is gated to the diamond owner
  for:
  - action
  - upgradeable
- id: lasttx
  tx: '0x92bf95dffc48f0bd3606badaf1f0150614046ccc258538ff02e275bef2ef0f5b'
  to: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  ok: true
  says: the signed claim path ran in July 2025; the explorer lists no later call to the diamond
  for:
  - evidence-3
- id: noraise
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: getMerkleTreeRoot(string)(bytes32)
  args:
  - c32b8e20-52be-420c-a391-0919f623c178
  is: '0x55185dbb3401deea3dcd53144d4a4fa6f3b2472f90a6ee217905dacf05fbc00a'
  says: the raise the July 2025 claim settled finished with this merkle root, still in the diamond's storage at
    the block
  for:
  - evidence-3
- id: noescrow
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: getEscrow(string)(address)
  args:
  - c32b8e20-52be-420c-a391-0919f623c178
  is: '0x9D1D8C43310a9d6f285BbE52235282D58F10430c'
  says: the same raise's escrow is registered in the diamond's storage at the block
  for:
  - evidence-3
- id: idle
  logs: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  topic: '0x8511384efa543c4c9f6cbba3d34a2fc2df4f9490df6b476af3bffa137bd7fe4b'
  from: 26437000
  to: 26438999
  count: 0
  says: no investment event on the diamond in the 2,000 blocks before the pinned block
  for:
  - notes
- id: team
  ref: https://raw.githubusercontent.com/angel-block/angelblock-contracts/57e3456b9bb50a0ea4a8b97111ed528d2738ff38/src/fundraising/contracts/fundraising/facets/raise/InvestorRaiseFacet.sol
  says: AngelBlock's own contracts repository holds this exact facet source; its header names security@angelblock.io
  for:
  - project
- id: teamsrc
  source: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  file: FundraisingDiamond.sol
  lines:
  - 6
  - 8
  has: security@angelblock.io
  says: the verified diamond source names the team's security contact
  for:
  - project
- id: escrow-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9D1D8C43310a9d6f285BbE52235282D58F10430c'
  is: 0
  says: the raise’s escrow holds no ETH at the block; its remaining asset is the USDT the balance check reads
  for:
  - notes
- id: role-member
  storage: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  slot: '0xbfb87fe0fde34331fbfb0a43399aa7a5821864fbe822811e0559b0673afd54d1'
  is: 1
  says: the validator member 0xafa1039a... is set in the access-control storage of the diamond (namespace keccak
    of role and member)
  for:
  - what
- id: member-eoa
  code: '0xafa1039aedd0b84a7ff618ae30a03a5ddb3ad2df'
  is: empty
  says: the validator role’s member is an EOA at the block
  for:
  - notes
- id: escrow-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d1d8c43310a9d6f285bbe52235282d58f10430c'
  is: 1486500000
  says: the raise’s escrow holds 1,486.5 USDT at the block
  for:
  - action
  - what
- id: pending-startup-claim
  call: '0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51'
  fn: getRejectedForStartup(string)(uint256)
  args:
  - c32b8e20-52be-420c-a391-0919f623c178
  is: 27806808750000000000000
  says: a pending rejected payout of about 27,806.8 tokens for the startup is still recorded for the raise at the
    block
  for:
  - action
  - what
- id: escrow-outsider-revert
  call: '0x9d1d8c43310a9d6f285bbe52235282d58f10430c'
  data: '0x18c0bbe5000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the escrow reverts InvalidSender for a withdrawal asked by anyone but the diamond
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-faf8eb28, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: ''its escrow holds nothing at the block'' is false - the raise''s registered escrow
    0x9d1d8c43310a9d6f285bbe52235282d58f10430c holds 1,486.5 USDT at block 26,438,999 (escrow-registered, escrow-usdt).;
    evidence-3 (the escrow-eth check''s ''nothing claimable sits in it''): that overclaims an ETH-only read - the
    diamond''s own view still reports a pending rejected payout for the startup on this raise (pending-startup-claim),
    and the escrow''s USDT leaves only through the diamond''s validator-sig (the card was edited after this answer)'
- who: reader-180, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 migration notice, INFORMATIONAL, impact funds-locked, unfixed third-party: the AngelBlock fundraising
    diamond''s 18 signed actions recover with plain ecrecover and require a stored validator-role member; the role
    was granted once at setup to 0xafa1039a... (an EOA, storage check at the block), no wired facet can grant or
    revoke it, and only an owner diamondCut changes the facet set, so a validator key whose account takes a real
    contract stops every signed action until the owner wires key management. Users and LayerZero executors submit
    the validator''s signatures, so its wallet never runs in those transactions and no vouch helps; an EIP-7702
    delegation keeps working. I corrected three points on the refuter''s objections: the July 2025 raise is finished
    but its escrow still holds 1,486.5 USDT (my earlier escrow check was ETH-only and the author''s raise lookup
    used a truncated id), the diamond''s own view records a pending rejected payout of about 27,806.8 tokens for
    the startup, and the impact is therefore funds-locked rather than liveness - the escrow pays out only through
    the diamond''s validator-signed calls, which revert InvalidSender to any other caller. The refuter confirmed
    the mechanism, the no-regrant path across all 27 wired facets, and the dormancy reading.'
- who: "reader-180"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: the single validator member is set in the diamond's own access-control storage and is the address the cited July 2025 transaction's recovery returned, no wired facet answers grantRole or revokeRole, the cut is owner-gated with a live owner, users and executors submit the key's signatures, and the finished raise's escrow still holds 1,486.5 USDT beside a recorded startup payout that only the diamond's validator-signed calls can move."
  claims: "169667722cf2f7c898314b588ffd845c3531ceae739ddd3dfdb08ff18d29f0aa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: investors and the startup lose; only the live owner's facet change prevents it. The checks were re-read at the card's block."
  claims: "499d91856c673d4076ca78bbefa5888a28f4473c63992fe7c3bc77c2b95066b9"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: investors' and the startup's funds lock; the live diamond owner can change facets to wire key rotation; checks re-ran at the block."
  claims: "499d91856c673d4076ca78bbefa5888a28f4473c63992fe7c3bc77c2b95066b9"
related: []
---

## What happens

Raise actions need a signature recovering to a holder of the diamond's stored validator role. A key whose account takes real code recovers to nothing; nothing wired can re-grant the role. Users submit the key's signatures, so actions revert until an owner upgrade, and escrowed payouts freeze.

## Evidence

- [verifySignature](https://etherscan.io/address/0xfaf8eb2857309c3a81be4e2fbac5f538911d4c51#code) recovers each signature with ECDSA and requires the stored validator role on the recovered address.
- [invest](https://etherscan.io/address/0x95923f57b5a27cb02770d18e3f4f1b31f5a5ee22#code) collects the investment from the sender: investors submit the validator's signature and cannot make its wallet vouch.
- A rejected-claim refund in [July 2025](https://etherscan.io/tx/0x92bf95dffc48f0bd3606badaf1f0150614046ccc258538ff02e275bef2ef0f5b) was the diamond's last recorded call; that raise finished, and its escrow still holds 1,486.5 USDT beside a pending startup payout of about 27,806.8 tokens.

## Reviewer notes

### Mechanism

Each call dispatches to a wired facet (27 wired at the block). Eighteen wired functions (creating, finishing, rescheduling and rejecting raises, setting the raise token, investing, the four claims, the six cross-chain receivers) carry an EIP-712 request plus (v, r, s). Each facet compiles in the SignatureService library: it rebuilds the digest (verifyingContract is the diamond), recovers with OpenZeppelin ECDSA's ecrecover call (ECDSA.sol line 152) and reverts IncorrectSigner unless hasRole(SIGNER_ROLE, signer) holds, SIGNER_ROLE = keccak256("IS SIGNER"). Its grantRole, revokeRole and renounceRole are internal, no wired facet calls them and their selectors resolve to no facet, so membership changes only through a diamondCut, gated to the owner (DiamondCutFacet.sol line 33). Under EIP-8151 real account code recovers to address(0), so that key's actions revert until the owner wires role management and rotates the key; an EIP-7702 delegation still recovers. Users and LayerZero executors send them (invest collects from msg.sender, claims pay msg.sender), so the signer's wallet never runs and cannot vouch: the amended text's third-party case. State at the block: no direct call since the July 2025 rejected-claim refund; that raise finished, and its escrow still holds 1,486.5 USDT (no ETH) beside a pending startup payout of about 27,806.8 tokens, movable only by the diamond's validator-signed calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the library recovers with ECDSA and asks the stored role; no wired code calls isValidSignature.
- Ruled out: A caller gate that only the validator may pass: the signed functions have no role check on msg.sender; invest collects from the caller and the claims pay the caller.
- Ruled out: A warm signer, a vouch or an EIP-7702 delegation saving the path: users and LayerZero executors send these transactions, only the signer's own code can write the vouch, and delegations still recover; only real account code breaks it.
- Ruled out: A signature-free exit for the same money: refundInvestment (failed raises), reclaimUnsold and refundStartup need no signature; the milestone and rejected claims on a finished raise do.
- Ruled out: A role change outside an upgrade: the library's grantRole, revokeRole and renounceRole have no call sites in any wired facet and their selectors resolve to no facet.
- Ruled out: A raise in flight at the block: the July 2025 raise has no finish data and no escrow in storage; whether any raise exists under the current facets stays a question.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): investors and the startup lose; only the live owner's facet change prevents it.
