---
id: distributor-22e95073-sender-gas-limits
format: 2
title: BILL airdrop claims sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Claims whose limit was estimated before activation with little margin run out of gas; the claimer
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  project: clique
  name: Distributor
  code: verified
  code_url: https://etherscan.io/address/0x22e95073d7a924660bb7222be327c9a6737dc68f#code
  copies: 4
  family: 13744d7983d78869fc47412a3c3fd06f
  upgradeable: 'no'
  admin: '0xbf9ff6038dc3ea4fc8f70b412a0f40b82f8b9642'
value:
  usd: 538
  whose: operator
  basis: held
activity:
  txs_90d: 188
impact: liveness
action: 'Claimers'' wallets that set the gas limit: estimate claim limits again after activation and resend any
  claim that ran out of gas.'
evidence_level: source
checks:
- id: entry
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: BaseDistributor.sol
  line: 294
  has: _signatureCheck(_amount, _released, _handler, _onBehalfOf, _signature, _root, signer, _extra);
  says: claim checks the signature against the stored signer
  for:
  - action
  - evidence-1
  - what
- id: sigcheck
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: BaseDistributor.sol
  lines:
  - 376
  - 378
  has: address recoveredSigner = ECDSA.recoverCalldata(prefixedHash, _signature); if (recoveredSigner != _signer)
    revert InvalidSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: staticcall
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: ECDSA.sol
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the recovery is a STATICCALL to the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: signer()(address)
  is: '0x2766d329b50fafec41c669f35a4148fa3a878945'
  says: the stored signer is 0x2766...8945
  for:
  - what
- id: active
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: active()(bool)
  is: true
  says: the airdrop is active at the block
  for:
  - what
- id: token
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: token()(address)
  is: '0xb1110919016846972056ab995054d65560d5f05e'
  says: the airdropped token is 0xb111...f05e
  for:
  - what
- id: symbol
  call: '0xb1110919016846972056ab995054d65560d5f05e'
  fn: symbol()(string)
  is: BILL
  says: that token's symbol is BILL
  for:
  - what
- id: tx
  tx: '0x4ec132d78a0879bfa8e85ed0ca128895f3b0d0a6bafe9a3bc707214d3dce9d99'
  to: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  ok: true
  says: a real claim sent directly to this address succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-b
  tx: '0x2c8c224837bfa17e9c3b72773ec2ad8bf10051b7d67ba2f2357c1f6fb5ae6563'
  to: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  ok: true
  says: a second real claim, from another claimer, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-last
  tx: '0x01218efc7b3b79972b2efb8d7b427ba075a3ea5f2a662c77409d2f2b8caa0d96'
  to: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  ok: true
  says: the last tight claim found, on 2026-11-20, succeeded
  for:
  - action
- id: claimed
  logs: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  topic: '0x286b28c8571c73086fa8d8852b677537690a70b51e1a76820fe50db64e127779'
  topics:
  - '0x000000000000000000000000382a135150a221730f5cf8445047e630eac67e96'
  from: 26339824
  to: 26339824
  count: 1
  says: that claim was for its sender 0x382a...7e96
  for:
  - evidence-2
- id: paid
  logs: '0xb1110919016846972056ab995054d65560d5f05e'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000fe79a178370165922846ee3e0d8e3ed59425f16a'
  - '0x000000000000000000000000382a135150a221730f5cf8445047e630eac67e96'
  from: 26339824
  to: 26339824
  count: 1
  says: the claim paid BILL from the vault to the claimer
  for:
  - notes
- id: sender-code
  code: '0x382a135150a221730f5cf8445047e630eac67e96'
  is: empty
  says: the claimer has no code and sets its own gas limit
  for:
  - justification
- id: r-today
  replay: '0xf3ea6ca30205c3c1360009d152cfdba23c72daa68a2eeca29a114b0d74366e49'
  run: today
  ok: true
  says: replayed today a claim reproduces its receipt (172,146 gas)
  for:
  - evidence-3
  - what
- id: r-8151
  replay: '0xf3ea6ca30205c3c1360009d152cfdba23c72daa68a2eeca29a114b0d74366e49'
  run: eip8151
  ok: true
  says: under EIP-8151 the same claim, with a wide limit, succeeds using 175,246 gas
  for:
  - evidence-3
  - what
- id: c-fee
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: BaseDistributor.sol
  lines:
  - 274
  - 277
  has: if (msg.value != fee_) {
  says: a first claim pays an ETH fee to this contract
  for:
  - whose
- id: c-wd
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: BaseDistributor.sol
  lines:
  - 231
  - 234
  has: function withdrawFee(address _recipient) external onlyOwner {
  says: only the owner takes the ETH out, all of it
  for:
  - whose
- id: c-wd-other
  call: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  fn: owner()(address)
  is: '0xbf9ff6038dc3ea4fc8f70b412a0f40b82f8b9642'
  says: the owner, the only caller withdrawFee accepts, is the operator's account 0xbf9f...
  for:
  - whose
- id: c-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  is: '298332273000000000'
  says: the contract holds 0.298 ETH of fees
  for:
  - whose
- id: team
  source: '0x22e95073d7a924660bb7222be327c9a6737dc68f'
  file: src/sub/Distributor.sol
  line: 30
  has: '@notice Clique Airdrop contract (Mekle + ECDSA), allows for multiple claims'
  says: the contract's notice names it a Clique airdrop contract
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-22e95073, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $538 held is 0.298 ETH of claim fees (claim requires msg.value == requiredFee, BaseDistributor.sol
    274-277) whose only exit is withdrawFee, onlyOwner (231-238); the address holds no BILL (the vault 0xfe79...
    pays). Set value.whose to operator, not users.; what-2: 183 claims were found before the study block, not 181
    (181 sent straight to this contract, 2 through claimers'' EIP-7702 accounts), and one of the 2, 0x627411ee...
    from 0x9c7674a3... (limit 199,848, least passing 197,116 at bl (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BILL airdrop Distributor (4 addresses): each claim recovers the stored signer (cold, +3,100) with
    no fixed gas; 33 of 181 direct claims before the block left under 3,100 spare (bisects 1,198-2,150, author''s
    and refuter''s); the held ETH is claim fees only the owner withdraws (operator). LOW PQ-18, liveness, candidate
    (no tight replay). Refuter''s whose and count fixes applied by the reader with its checks; resubmitted ACCEPTED.
    A claim through a user''s EIP-7702 account was also tight; no row (EIP-7702 accounts get none).'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "9bf5b15b782be231912e0da1b21c97afd2fe65f37605c459626b0cb58d08e28d"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clique: Distributor.sol:30 reads \"@notice Clique Airdrop contract (Mekle + ECDSA), allows for multiple claims\"; 18 checks and the header facts hold on the node, 2 replays or refs not re-run here"
  claims: "3f7fd6f23ad91f2e60c9ad7a972ffaaebee7228d631383fc4d237facecbd6123"
related: []
---

## What happens

This airdrop pays BILL from its vault to a claimer when its stored signer signed the claim, recovered by ecrecover with no fixed gas amount. 33 of the 181 claims sent straight to it before the study block left under 3,100 gas spare, the extra that recovery costs under EIP-8151.

## Evidence

- [claim](https://etherscan.io/address/0x22e95073d7a924660bb7222be327c9a6737dc68f#code) recovers the signer with a STATICCALL to the precompile, with no gas amount in code, and requires the stored signer.
- [A real claim](https://etherscan.io/tx/0x4ec132d78a0879bfa8e85ed0ca128895f3b0d0a6bafe9a3bc707214d3dce9d99) set a 174,679 gas limit, 2,150 above the least that passes; another left 1,198.
- [A claim with a wider limit](https://etherscan.io/tx/0xf3ea6ca30205c3c1360009d152cfdba23c72daa68a2eeca29a114b0d74366e49) still succeeds replayed under EIP-8151.

## Reviewer notes

### Mechanism

claim (BaseDistributor.sol 253-300) is payable and open while active; after the Merkle check and fee it calls _signatureCheck (294), which recovers the signer with Solady recoverCalldata (376; ECDSA.sol 104, staticcall(gas(), 1, ...): no gas amount in code) and requires signer() (378), then pays through the hooks (298). One recovery per claim (the study saw 183 calls in 183 transactions). The signer 0x2766...8945 is not the sender, so cold: +3,100 under EIP-8151; the replay of 0xf3ea...6e49 (limit 262,018) uses 172,146 today and 175,246 under EIP-8151. Claims were found from AirdropClaimed logs, blocks 25,788,999 to 26,538,999 (2,000-block windows), with each transaction's limit and receipt: 185 sent to this address (181 up to block 26,438,999); 34 (33 up to the block) had limit - used of 2,533, 2,534 or 1,198, and since the least passing limit is at least the gas used, each left under 3,100. eth_call bisect at the block before, same sender, calldata and value: 0x4ec1...9d99 (sender 0x382a...7e96, no code) passes at 172,529, fails at 172,528 (2,150 margin); 0x2c8c...6563 and 0x5cf3...7c35 pass at their gas used and leave 1,198. The last tight claim found is 0x0121...0d96 (2026-11-20). The contract is active with an open window at the block. No replay of a tight claim exists.

### Checks

- Team: line 30 of Distributor.sol in the verified source reads "@notice Clique Airdrop contract (Mekle + ECDSA), allows for multiple claims".
- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a gas amount fixed in the code: ECDSA.sol line 104 passes gas() to the precompile.
- Ruled out: a bundled step checking the same signer: the cited claims call this address directly; their receipts log only from it and the BILL token.
- Ruled out: a lasting stop: limits track the estimate (limit - used is 2,533 to 2,534 for most tight claims), so limits estimated after activation include the new cost.
- Ruled out: claims sent through EIP-7702 accounts: 0x627411ee3c38c2b22ccf7363a92c84cd8e663d80b1a6731ac3760a41a85e4dd0 was sent to the account 0x9c7674a3da12ce537eec57853bf7fcae0ce97cb1 itself (limit - used 2,732); its gas limit belongs to that account's transaction, not counted here.
- Ruled out: the signer's migration notice is the separate card distributor-22e95073-rotate-signer-before-migrating, not folded here.
- Ruled out: the family's three other addresses: this card is about this address only.

### Questions

- A replay of 0x4ec132d78a0879bfa8e85ed0ca128895f3b0d0a6bafe9a3bc707214d3dce9d99 under eip8151 and eip8151_more_gas would confirm the failure and that more gas fixes it; the dossier holds none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
