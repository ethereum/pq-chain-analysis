---
id: flymintervoucher-1109e476-fixed-signer
format: 2
title: FLY reward claims stop for good if the voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  name: FLYMinterVoucher
  code: verified
  code_url: https://etherscan.io/address/0x1109e476ee25ce6e0838e331df3e23e7ae4af443#code
  copies: 3
  family: fd060f9dad81203c9b841ef58ee873a5
  upgradeable: 'no'
  admin: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new minter with a new signer before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 69
  has: require(dg.recover(sig) == signer, "Invalid signature");
  says: a voucher counts only if its ECDSA signer is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immut
  source: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 25
  has: address public immutable signer;
  says: the signer is an immutable, fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 37
  has: signer = _signer;
  says: the signer is set only in the constructor
  for:
  - action
  - evidence-1
- id: nft
  source: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 49
  has: require(pilot.xboxIdOf(msg.sender) != 0, "Pilot NFT not owned");
  says: the claimant must hold a Pilot NFT
  for:
  - what
- id: mint
  source: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  file: project:/contracts/FLYMinterVoucher.sol
  line: 98
  has: fly.mint(who, flyOut);
  says: a claim mints new FLY to the claimant
  for:
  - evidence-1
  - what
  - whose
- id: signer
  call: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  fn: signer()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: the voucher signer at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  fn: owner()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: the owner of this contract is the signer account
  for:
  - action
- id: eoa
  code: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: nonce
  nonce: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: 78
  says: the signer account has sent 78 transactions, so its key is live
  for:
  - notes
- id: paused
  call: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  fn: paused()(bool)
  is: false
  says: the minter is not paused
  for:
  - notes
- id: norole
  call: '0x045fbcd8b31ca40f60f0535040cef485025c18f6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  is: false
  says: this minter does not hold FLY's MINTER_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: mintrev
  call: '0x045fbcd8b31ca40f60f0535040cef485025c18f6'
  fn: mint(address,uint256)()
  args:
  - '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  - 1
  from: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  reverts_with: is missing role 0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6
  says: a FLY mint from this minter reverts for the missing role
  for:
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x045fbcd8b31ca40f60f0535040cef485025c18f6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  is: true
  says: the signer account holds FLY's default admin role, which grants roles
  for:
  - evidence-2
  - what
- id: pilotowner
  call: '0x0b9365a1b03bf1c4e5c01fcc02c8dde414ec5b3f'
  fn: owner()(address)
  is: '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  says: the signer account owns Pilot
  for:
  - evidence-2
  - what
- id: pilotonly
  call: '0x0b9365a1b03bf1c4e5c01fcc02c8dde414ec5b3f'
  fn: updateMetrics(address,uint256,uint256,uint256)()
  args:
  - '0xc90a5663326637d6c852258400ca9643ca4aef5f'
  - 0
  - 0
  - 0
  from: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  reverts_with: 'Ownable: caller is not the owner'
  says: Pilot's updateMetrics refuses this minter
  for:
  - what
- id: flyname
  call: '0x045fbcd8b31ca40f60f0535040cef485025c18f6'
  fn: name()(string)
  is: Metaero FLY
  says: the FLY token is Metaero's
  for:
  - what
- id: pilotname
  call: '0x0b9365a1b03bf1c4e5c01fcc02c8dde414ec5b3f'
  fn: name()(string)
  is: Metaero Pilot
  says: the Pilot NFT is Metaero's
  for:
  - what
- id: grant
  selector: '0x045fbcd8b31ca40f60f0535040cef485025c18f6'
  fn: grantRole(bytes32,address)
  says: FLY has grantRole, which its admin uses to grant the minter role
  for:
  - evidence-2
  - what
- id: transfer
  selector: '0x0b9365a1b03bf1c4e5c01fcc02c8dde414ec5b3f'
  fn: transferOwnership(address)
  says: Pilot's owner can hand its ownership to another address
  for:
  - what
- id: who-sends
  source: '0x1109e476ee25ce6e0838e331df3e23e7ae4af443'
  file: 'project:/contracts/FLYMinterVoucher.sol'
  line: 50
  has: '_verifyVoucher(msg.sender, minutesPlayed, score, ach, progressPct, bonusHours, nonce, sig);'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-1109e476, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Settled as before, after the refuter agreed; re-submitted for the rule that a team name carries
    a check: project dropped: no check names the team'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: source lines 25/37/69 show the voucher signer is immutable, set only in the constructor, no ERC-1271 path; node checks confirm the dormant but reopenable claim state PQ-17 describes"
  claims: "1366a7853a72f4fa81dbc4c83b978186bce665e983b529291f6b0528d944af91"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "3986d04702b3b2167774a6f09e193ac8027a5481ae19270e55dc67cff902bc81"
related: []
---

## What happens

This minter mints FLY to a Pilot NFT holder who shows a voucher signed by one key fixed in its code. Claims fail today: it lacks FLY's minter role and does not own Pilot; the signer's account controls both. If that account takes real code, claims fail for good. Claimants can't make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x1109e476ee25ce6e0838e331df3e23e7ae4af443#code) mints only for a voucher whose ECDSA signer equals the signer set once at deployment.
- At this block the minter lacks [FLY](https://etherscan.io/token/0x045fbcd8b31ca40f60f0535040cef485025c18f6)'s minter role; the signer account is FLY's admin and Pilot's owner.

## Reviewer notes

### Mechanism

claim (lines 40-52) requires a Pilot NFT (xboxIdOf), then _verifyVoucher (lines 54-70) hashes the voucher, marks it used and requires that ECDSA.recover of the signature equals the immutable signer (line 25, set in the constructor, line 37). _processClaim mints FLY through fly.mint (line 98) and writes Pilot metrics through pilot.updateMetrics (line 100). FLY's name() is Metaero FLY and Pilot's is Metaero Pilot. The signer is 0xc90a...ef5f, an account without code (nonce 78), which is also this contract's owner, FLY's DEFAULT_ADMIN_ROLE holder and Pilot's owner. At block 26,438,999 this contract lacks FLY's MINTER_ROLE (a mint from it reverts with AccessControl) and Pilot's updateMetrics reverts for it with Ownable: caller is not the owner, so every claim reverts today. The signer account can reopen the path: grantRole on FLY and transferOwnership on Pilot. Owner functions here (pause, unpause, setEmissionMul) cannot change the signer, and the contract is not upgradeable. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyVoucher only compares the ECDSA recovery with the immutable (line 69).
- Ruled out: a path closed for good: the claim path is dormant, not closed; the signer account holds FLY's admin role (grantRole is in FLY's code) and owns Pilot (transferOwnership is in Pilot's code), so it can reopen it.
- Ruled out: a signature others relied on (rechecked later): a voucher is a reward the claimant pays nothing for, and the signer, as owner, can already pause claims without migrating; this is a migration notice.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA, which calls the precompile with all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
