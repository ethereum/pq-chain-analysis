---
id: pass-28e5552e-fixed-signer
format: 2
title: Glass Pass invitations fail once the inviter who signed them has real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an inviter moves to real code; the invitee then loses that invitation and cannot make
  the inviter vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  name: Pass
  code: verified
  code_url: https://etherscan.io/address/0x28e5552e8f51de209e18cddf90d2a4f260f26216#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdb6c1a8af1883262aad221a25816468ef693d4a2'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Ask inviters to have their invitations claimed before moving to real code, or turn on open claims for invitees
  left out.
evidence_level: source
checks:
- id: sender
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  line: 569
  has: address signer = verifySignature(msg.sender, _signature);
  says: the invitee sends the call, and the signature is over the invitee's address
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  line: 570
  has: if (invitedBy[signer] == address(0)) revert Unauthorized();
  says: the claim reverts unless the recovered signer has an inviter on record
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  lines:
  - 574
  - 589
  has: _mint(msg.sender, id);
  says: an accepted invitation mints the pass to the caller
  for:
  - what
  - whose
- id: recover
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  line: 557
  has: return ecrecover(prefixedHash, _v, _r, _s);
  says: the signer is recovered with ecrecover and nothing else is asked
  for:
  - evidence-1
  - justification
  - what
- id: memberset
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  line: 592
  has: invitedBy[msg.sender] = _invitedBy;
  says: whoever claims a pass gets an inviter on record and can then invite
  for:
  - what
- id: genesisset
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  line: 422
  has: invitedBy[genesis] = genesis;
  says: the constructor records the first inviter
  for:
  - what
- id: skipopen
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  line: 572
  has: checkEligibility(id, false);
  says: a signed claim does not depend on the open flag
  for:
  - notes
- id: openclaim
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  lines:
  - 499
  - 505
  has: checkEligibility(id, true);
  says: openClaim mints to the caller without a signature when open is set
  for:
  - action
  - what
- id: openset
  source: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  file: Pass.sol
  lines:
  - 433
  - 435
  has: function changeOpenClaimStatus(bool _open) public onlyOwner
  says: the owner turns open claims on or off
  for:
  - action
  - what
- id: open
  call: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  fn: open()(bool)
  is: 'false'
  says: open claims are off
  for:
  - what
- id: owner
  call: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  fn: owner()(address)
  is: '0xdb6c1a8af1883262aad221a25816468ef693d4a2'
  says: the owner is set, so open claims can be turned on
  for:
  - action
  - what
- id: ownercode
  code: '0xdb6c1a8af1883262aad221a25816468ef693d4a2'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: genesis
  call: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  fn: genesis()(address)
  is: '0x229958eb3b8fb06dc345f86f4dba53050663ca66'
  says: the first inviter
  for:
  - evidence-2
- id: genesisinv
  call: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  fn: invitedBy(address)(address)
  args:
  - '0x229958eb3b8fb06dc345f86f4dba53050663ca66'
  is: '0x229958eb3b8fb06dc345f86f4dba53050663ca66'
  says: the first inviter passes the inviter check
  for:
  - evidence-2
- id: genesiscode
  code: '0x229958eb3b8fb06dc345f86f4dba53050663ca66'
  is: empty
  says: the first inviter has no code, so its signatures recover
  for:
  - evidence-2
- id: ownerpass
  call: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdb6c1a8af1883262aad221a25816468ef693d4a2'
  is: '1'
  says: the owner holds one pass
  for:
  - evidence-3
- id: ownerinv
  call: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  fn: invitedBy(address)(address)
  args:
  - '0xdb6c1a8af1883262aad221a25816468ef693d4a2'
  is: '0x229958eb3b8fb06dc345f86f4dba53050663ca66'
  says: the owner's inviter on record is the first inviter
  for:
  - evidence-3
- id: zeroinv
  call: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  fn: invitedBy(address)(address)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: an empty recovery does not pass the inviter check
  for:
  - notes
- id: claimtx
  tx: '0x6e3b3a477d2479b319d53a86095fe938b1b7c112782b026dc11eaca208f65baa'
  to: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  ok: true
  says: the owner's claimInvitation transaction succeeded
  for:
  - evidence-3
- id: claimlog
  logs: '0x28e5552e8f51de209e18cddf90d2a4f260f26216'
  topic: '0xa2505bb9d406b492ad9f3e41d58aa05145501156da23c9780b2e3e257f377579'
  from: 16867571
  to: 16867571
  has: 229958eb3b8fb06dc345f86f4dba53050663ca66
  says: the PassMinted event of that block names the first inviter
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28e5552e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''a member'' is undefined and reads as a pass holder, which is wrong: a pass received
    by transfer gives no right to invite, and an account that claimed keeps it after giving the pass away. Say ''the
    first inviter or anyone who has claimed a pass'', and use the same words in the action. (the card was edited
    after this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Glass Pass: an invitee submits an invitation signed by an earlier inviter, whom no function
    can replace. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling): the invitee loses
    and cannot make the inviter vouch. Signed claims are open. Refuter disagreed on the word member; corrected.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Glass Pass: an invitee submits an invitation signed by an earlier inviter, whom no function can replace. PQ-17 INFORMATIONAL, liveness, unfixed t"
  claims: "8728bad7e24592a797a12db190b6c73daff02308bdf360fce57dfee895cb2d30"
related: []
---

## What happens

Glass Pass mints a pass to an invitee who submits an invitation signed by the first inviter or by anyone who has claimed a pass. If that inviter's account takes real code, the claim fails and the invitee cannot make it vouch. Claims without an invitation are off; the owner can turn them on.

## Evidence

- [claimInvitation](https://etherscan.io/address/0x28e5552e8f51de209e18cddf90d2a4f260f26216#code) recovers the signer over the caller's address and reverts unless that signer has an inviter on record.
- [The first inviter](https://etherscan.io/address/0x229958eb3b8fb06dc345f86f4dba53050663ca66) is recorded as an inviter and has no code, so invitations it signs still count.
- [A past claim](https://etherscan.io/tx/0x6e3b3a477d2479b319d53a86095fe938b1b7c112782b026dc11eaca208f65baa) minted the owner's pass and recorded the first inviter as its inviter.

## Reviewer notes

### Mechanism

claimInvitation (lines 565-575) calls verifySignature(msg.sender, signature), which recovers with ecrecover over the EIP-191 hash of the caller's address, and reverts if invitedBy[signer] is zero. A signer with real code recovers to the zero address, whose entry is empty, so the call reverts; an EIP-7702 delegation still recovers. invitedBy is written in two places: the constructor (genesis) and mint (msg.sender, on its own claim). No function removes or replaces an inviter's entry. The compared value is a stored record, not the user named in the call or the caller, so this is a trusted key and neither entry by the entrant's own signature nor a shortcut beside a direct call by the signer. The invitee sends the call and loses; the inviter does not. The signed path is live: claimInvitation passes false to checkEligibility and so skips the open flag, and has no date, cap or pause. It stays open to a caller who has not claimed, for a free username.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code check on the signer: verifySignature and recoverSigner only call ecrecover (lines 513-558).
- Ruled out: a direct call by the inviter: claimInvitation always mints to msg.sender and needs a signature; no function lets a member approve an invitee.
- Ruled out: openClaim as a way that is open today: open is false. The owner has no code and can set it, which admits any caller without an invitation.
- Ruled out: another inviter: any other member can sign a new invitation for the same invitee, so one inviter's migration voids that inviter's invitations and not the whole path.
- Ruled out: a zero recovery passing the gate: genesis is not zero, and invitedBy of the zero address is zero at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
