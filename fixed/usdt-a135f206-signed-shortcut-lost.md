---
id: usdt-a135f206-signed-shortcut-lost
format: 2
title: 'Unminted USDT-named token: permit stops for holders with real code'
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops, and only for holders who move to real code; approve still works and no tokens
  exist.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0xa135f2061f7f66888c90cb4b38ca93f89914dbb6#code
  copies: 2
  family: 0d4b94d7f38c5bdc7408e5b8242184d4
  upgradeable: 'no'
  admin: '0x9f6d64217dc6ce262525afb4634d802dd7d2573b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If tokens are minted, tell holders that permit stops once their account takes real code; a direct approve
  call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  fn: name()(string)
  is: USDT
  says: the token is named USDT
  for:
  - what
- id: supply
  call: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-3
  - justification
  - what
- id: minted
  call: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  fn: minted()(uint256)
  is: 0
  says: the running total of minted tokens is 0
  for:
  - evidence-3
  - what
- id: owner
  call: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  fn: owner()(address)
  is: '0x9f6D64217DC6Ce262525aFb4634d802DD7D2573b'
  says: the owner is 0x9f6d...573b
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x9f6d64217dc6ce262525afb4634d802dd7d2573b'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: permit-body
  source: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  file: USDT.sol
  lines:
  - 131
  - 164
  has: function permit(
  says: permit builds the EIP-712 digest, recovers the signer and writes the allowance
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  file: USDT.sol
  line: 159
  has: address recovered = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  file: USDT.sol
  line: 160
  has: require(recovered == owner_, "Invalid signature");
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-zero
  call: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000cafe0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a permit for holder 0xbeef whose signature recovers zero reverts
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  file: USDT.sol
  lines:
  - 110
  - 114
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000cafE'
  - '1'
  from: '0x000000000000000000000000000000000000bEEF'
  is: true
  says: any account can approve directly
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: mint-body
  source: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  file: USDT.sol
  lines:
  - 77
  - 85
  has: function mint(address to, uint256 amount) external onlyOwner {
  says: mint is owner-only, adds to minted and totalSupply, and is capped by MAX_MINT
  for:
  - action
  - evidence-3
  - what
- id: mint-cap
  source: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  file: USDT.sol
  line: 28
  has: uint256 public constant MAX_MINT = 1_000_000 * 10**decimals;
  says: at most 1,000,000 tokens can be minted
  for:
  - what
- id: only-owner
  source: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  file: USDT.sol
  line: 53
  has: require(msg.sender == owner, "Not owner");
  says: onlyOwner admits only the stored owner
  for:
  - evidence-3
  - what
- id: mint-owner
  call: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x9f6d64217dc6ce262525afb4634d802dd7d2573b'
  is: 0x
  says: the owner can mint at the block
  for:
  - action
  - evidence-3
  - what
- id: mint-other
  call: '0xa135f2061f7f66888c90cb4b38ca93f89914dbb6'
  data: '0x40c10f19000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: Not owner
  says: another account cannot mint
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a135f206, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDT-named token 0xa135f206. permit runs ecrecover on the EIP-712 Permit digest and requires
    the result to equal owner_. Under EIP-8151 the result is zero for a holder whose account has real code, so permit
    reverts with ''Invalid signature''. approve still sets the caller''s allowance directly, with no signature.
    Neither ERC-1271 selector is in the code. Dormant at block 26438999: totalSupply and minted are both 0. The
    owner 0x9f6d...573b is an account with no code. A simulated mint from it succeeds; one from any other account
    reverts ''Not owner''. Minting is capped at 1,000,000 tokens. Not upgradeable. Holds no ETH. Rated INFORMATIONAL,
    PQ-19, signed shortcut lost. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: USDT.sol confirms permit's recovery check and direct approve; pinned reads show zero supply and minted total with owner minting enabled; no duplicate exists."
  claims: "561ab0f286986b34b11df6c5f33bfba6ba3ae4162a03c3cbc5db4efaa82f16bc"
related: []
---

## What happens

This token named USDT lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. It is dormant: nothing was ever minted, and its owner can mint up to 1,000,000 tokens. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa135f2061f7f66888c90cb4b38ca93f89914dbb6#code) reverts unless ecrecover returns the holder named in the call; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xa135f2061f7f66888c90cb4b38ca93f89914dbb6#code) sets the caller's own allowance without a signature.
- [mint](https://etherscan.io/address/0xa135f2061f7f66888c90cb4b38ca93f89914dbb6#code) is open only to the owner 0x9f6d...573b; totalSupply and minted are 0 at the block.

## Reviewer notes

### Mechanism

permit (USDT.sol lines 131-164) checks the deadline, builds the EIP-712 Permit digest with the holder's nonce, calls ecrecover (line 159) and requires the result to equal the holder named in the call (line 160) before it writes the allowance. Under EIP-8151 ecrecover returns zero for a holder whose account has real code; zero does not equal that holder's address, so permit reverts with 'Invalid signature', as a call whose signature recovers zero shows at the block. approve (lines 110-114) sets the caller's own allowance with no signature. Neither ERC-1271 selector is in the code. At block 26,438,999 totalSupply() and minted() are 0; minted only grows (lines 77-85), so no token was ever minted. mint is onlyOwner (lines 52-55) and capped at MAX_MINT, 1,000,000 tokens of 6 decimals (line 28). owner() is 0x9f6d64217dc6ce262525afb4634d802dd7d2573b, an account with no code; a simulated mint from it succeeds and one from another account reverts with 'Not owner'.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit has no such branch (lines 131-164).
- Ruled out: a closed path for good: no tokens exist, but the owner can mint at the block, as a simulated mint shows.
- Ruled out: another signed function: permit is the only function in the source that calls ecrecover.
- Ruled out: a failure with nobody migrating: ecrecover is called with all gas, and no party holds a signature that the token checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
