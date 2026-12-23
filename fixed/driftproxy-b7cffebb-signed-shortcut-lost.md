---
id: driftproxy-b7cffebb-signed-shortcut-lost
format: 2
title: DRIFT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  name: DriftProxy
  project: drift
  code: verified
  code_url: https://etherscan.io/address/0x6f0d9b6cf55bf62864a108c38efdfbc174c42099#code
  proxy_of: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc2a47c9bd6b75832c6ec74be4338158b43ebad13'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  slot: '0x20882e7e0b3c1661dc1474ff6a22afb8e557e42e9ade77c07c8ee84ac37bea1b'
  is: '0x0000000000000000000000006f0d9b6cf55bf62864a108c38efdfbc174c42099'
  says: the proxy's implementation slot names the code that runs here
  for:
  - proxy_of
- id: impl-code
  code: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  is: contract
  says: the named implementation holds running code
  for:
  - proxy_of
- id: upgrade-fn
  source: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  file: DriftProxy.sol
  lines:
  - 594
  - 596
  has: function upgradeTo(address newImplementation) external isProxyAdminWithFallback { _upgradeTo(newImplementation);
    }
  says: only the proxy admin replaces the implementation
  for:
  - upgradeable
- id: admin-guard
  source: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  file: DriftProxy.sol
  lines:
  - 551
  - 556
  has: if (msg.sender == _getAdmin()) { _; } else { _fallback(); }
  says: upgradeTo runs only for the stored admin; other callers fall through to the token
  for:
  - upgradeable
- id: admin-slot
  storage: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  slot: '0x444d5549c1b0fc679fe1d30daefb9b9e9d70ad980174932fc88b58cd57e10211'
  is: '0x000000000000000000000000c2a47c9bd6b75832c6ec74be4338158b43ebad13'
  says: the proxy admin slot holds 0xc2a47c9bd6b75832c6ec74be4338158b43ebad13
  for:
  - upgradeable
- id: admin-account
  code: '0xc2a47c9bd6b75832c6ec74be4338158b43ebad13'
  is: empty
  says: the proxy admin is an account without code
  for:
  - upgradeable
- id: no-1271
  bytecode: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: permit-fn
  selector: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers through the ecrecover precompile
  for:
  - what
- id: approve-body
  source: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 155
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: approve is a direct call of the holder
  for:
  - evidence-2
- id: decimals
  call: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  fn: decimals()(uint8)
  is: 18
  says: DRIFT has 18 decimals
  for:
  - whose
- id: supply
  call: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  fn: totalSupply()(uint256)
  is: '7561298316868576438607235175'
  says: '7,561,298,316.87 DRIFT are outstanding at this address at the block'
  for:
  - what
  - whose
- id: symbol
  call: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  fn: symbol()(string)
  is: DRIFT
  says: the token's symbol is DRIFT
  for:
  - what
- id: paused
  call: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  fn: paused()(bool)
  is: false
  says: the token is not paused at this block
  for:
  - what
- id: self-balance
  call: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  is: '128962396492722585647061858'
  says: the token contract itself holds 128,962,396.49 DRIFT; the rest of the outstanding supply sits with holders
  for:
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  is: '728130000000000'
  says: the tool's $1 value line is 0.00072813 ETH stranded at the token contract at the block
  for:
  - whose
- id: team
  source: '0x6f0d9b6cf55bf62864a108c38efdfbc174c42099'
  file: DriftToken day 4.sol
  line: 18
  has: DRIFT is the studio token behind the Drift studio
  says: the token's verified source names the Drift studio as its team
  for:
  - project
- id: last-activity
  logs: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25982850
  to: 25982850
  count: 2
  says: the token's last block with a Transfer log, 25,982,850, about 63 days before the pinned block, holds its
    2 closing transfers
  for:
  - what
- id: no-events-tail
  logs: '0xb7cffebb06621287c7850ffefb22c30252e78e6b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25982851
  count: 0
  says: 'no Transfer log in the 456,148 blocks after the token''s last transfer: the token is dormant at the pinned
    block'
  for:
  - what
- id: admin-live
  nonce: '0xc2a47c9bd6b75832c6ec74be4338158b43ebad13'
  is: 336
  says: the owner and proxy admin EOA has sent 336 transactions, so it is live and could restart the dormant token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0xb7cffebb, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''The token is live'' is false - the token''s last event of any kind is in block 25,982,850,
    about 63 days (456,149 blocks) before the pinned block, and the whole 90 days to the block hold 7 transfers
    and 1 plain approve() (permit, the card''s subject, never called); the card must state this dormancy - its owner
    EOA (nonce 336, also the proxy admin) could restart the token - instead of asserting liveness (the card was
    edited after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The DRIFT proxy (0xb7cffebb, PQ-19, INFORMATIONAL) lets holders approve a spender with an ECDSA-signed
    permit beside a direct approve call; under EIP-8151 a holder whose account takes real code loses only the signed
    way. The refuter agreed but objected to the card''s ''live'' claim: its own windowed log scan found the last
    event of any kind in block 25,982,850, about 63 days before the pinned block. I re-scanned the full 90 days
    myself one 10,000-block window at a time and found exactly 7 transfers, the last two in 25,982,850, none after
    - the refuter''s numbers hold. Correction: what-3 now states the dormancy (''not paused but dormant''), backed
    by a new last-activity logs check (2 transfers in 25,982,850), a no-events-tail logs check (count 0 from 25,982,51...
    from 25,982,851 to the block) and the owner/admin EOA nonce (336, live, could restart it); re-submitted, ACCEPTED.
    Settled re-rated from LOW to INFORMATIONAL: a migration notice - nothing breaks unless a holder itself moves
    its account to code, and then only the signed shortcut is lost while the direct call keeps working.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block, including the corrected dormancy: last transfer 25,982,850, zero Transfer logs after it, owner nonce 336."
  claims: "6e7966ebdbb11d68ea4b7916cbc849c90a4a6462b913fe831a95a9a957d38c17"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit recovers to the named holder with no ERC-1271 path, unsigned approve beside it, token not paused, last transfer 25,982,850 with zero Transfer logs after, admin nonce 336."
  claims: "2692e40e533ba22a787173c4dc9005d4c4530c2c963d720f6fd69a949b9103a2"
related: []
---

## What happens

The DRIFT token lets a holder approve a spender by signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is not paused but dormant: its last transfer moved 63 days before the pinned block.

## Evidence

- [permit](https://etherscan.io/address/0x6f0d9b6cf55bf62864a108c38efdfbc174c42099#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6f0d9b6cf55bf62864a108c38efdfbc174c42099#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Users call the proxy at this address; it delegates every call to the implementation its storage slot names, read at the block. permit (ERC20PermitUpgradeable.sol, line 49) builds the typed digest, recovers the signer with the ECDSA library (line 66), which calls the ecrecover precompile (ECDSA.sol, line 142), and requires the recovered address to equal the named holder (line 67) before it sets the allowance. Under EIP-8151 that precompile returns no address when the recovered account has real code, the library reverts, and that holder's permit fails; an account holding an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol, line 155) sets the caller's own allowance with no signature, so the same act stays open by a direct call. The proxy admin can still replace the implementation. The token is dormant, not closed: its last transfer moved in block 25,982,850, about 63 days before the pinned block, permit is open in the code and the owner and proxy admin EOA (336 transactions) could restart the token, so a holder who later takes code on a live token still loses this shortcut.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation's code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the token's own source or its libraries recovers a signature on a path other than permit.
- Ruled out: an unused copy or a dead token: totalSupply() at this address is 7,561,298,316,868,576,438,607,235,175 base units, and paused() is false.
- Ruled out: the row's earlier note of a removed implementation: the proxy's slot names 0x6f0d9b6cf55bf62864a108c38efdfbc174c42099, that code is verified and live, and the calls above ran through the proxy against it, so this address is the one in use.
- Ruled out: a sender-gas-limit notice beside this card: the study's tables hold no replay of a transaction calling this token, so the card makes none.
- Whose: the tool's $1 is 0.00072813 ETH stranded at the token contract at the block; the contract itself holds 128,962,396.49 of the 7,561,298,316.87 DRIFT outstanding (1.7%), so the balance the notice is about sits with holders, not the operator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
