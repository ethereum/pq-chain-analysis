---
id: contract-b60c63c5-signed-shortcut-lost
format: 2
title: RLR holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  code: bytecode
  code_url: https://etherscan.io/address/0xb60c63c5e408c434fc2338cb6b97b72c5f967284#code
  copies: 4
  family: 1d9ca07e84108c22f5fb4122aa1b7b96
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: executed
checks:
- id: symbol
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  fn: symbol()(string)
  is: RLR
  says: the token's symbol is RLR
  for:
  - what
- id: supply
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  fn: totalSupply()(uint256)
  is: '110000000000000000000000'
  says: the supply is 110,000 RLR
  for:
  - evidence-2
  - what
- id: bal-migrator
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5ae3d77e5ed48f8cc88bb9eabce9e41d954ec86d'
  is: '109965000000000000000000'
  says: the token migrator holds 109,965 RLR
  for:
  - evidence-2
  - what
- id: bal-self
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  is: '35000000000000000000'
  says: the token holds 35 RLR itself; with the migrator's, the whole supply
  for:
  - what
- id: permit-ok
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bdd5f5e3203c774bb03ee86220d9a36a1a0e9c2ca87e0b48adc896a54932692be3aa5e6fdb3d8700cbc44c8261f059e15f333ae271e0767ff199995ff9bc7f7ee'
  is: 0x
  says: a permit signed with ECDSA by the owner named in the call succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bdd5f5e3203c774bb03ee86220d9a36a1a0e9c2ca87e0b48adc896a54932692be3aa5e6fdb3d8700cbc44c8261f059e15f333ae271e0767ff199995ff9bc7f7ee'
  reverts_with: 'permit: unauthorized'
  says: 'the same signature naming another owner reverts: the recovered address must equal the owner'
  for:
  - evidence-1
  - what
- id: code-ok
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bdd5f5e3203c774bb03ee86220d9a36a1a0e9c2ca87e0b48adc896a54932692be3aa5e6fdb3d8700cbc44c8261f059e15f333ae271e0767ff199995ff9bc7f7ee'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x60006000fd'
  is: 0x
  says: 'the permit still succeeds when the owner''s account holds code that reverts: the account is never asked'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder approves by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: delegate-ok
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  data: '0x5c19a95c0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: a holder delegates its votes by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x5ae3d77e5ed48f8cc88bb9eabce9e41d954ec86d'
  fn: swapTokens(uint256)
  args:
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Swap is paused
  says: the migrator's swap is paused for anyone but its owner
  for:
  - evidence-2
  - what
- id: unpause
  source: '0x5ae3d77e5ed48f8cc88bb9eabce9e41d954ec86d'
  file: Users/akshaycm/Documents/relay3r.network/contracts/TokenMigrator.sol
  lines:
  - 53
  - 55
  has: function unpauseSwap() public onlyOwner
  says: only the migrator's owner can unpause the swap
  for:
  - evidence-2
  - what
- id: mig-owner
  call: '0x5ae3d77e5ed48f8cc88bb9eabce9e41d954ec86d'
  fn: owner()(address)
  is: '0xAa9E20bAb58d013220D632874e9Fe44F8F971e4d'
  says: the migrator's owner
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0xaa9e20bab58d013220d632874e9fe44f8f971e4d'
  is: empty
  says: the owner is a key with no code, presumed live
  for:
  - what
- id: dbs-ok
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  data: '0xc3cda52000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c7edb62ba070b23afbc688e1ac223e6ad7e02daf7c39bf3af2f318b7a51ddcf7c2904ae8c4fe7d2d3c338f9ee3b952114de867e9db4a3fa8d36518f4c8c852511'
  is: 0x
  says: delegateBySig with a bare ECDSA signature and no owner argument succeeds
  for:
  - action
  - what
- id: dbs-nonce
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  data: '0xc3cda52000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c7edb62ba070b23afbc688e1ac223e6ad7e02daf7c39bf3af2f318b7a51ddcf7c2904ae8c4fe7d2d3c338f9ee3b952114de867e9db4a3fa8d36518f4c8c852511'
  reverts_with: 'delegateBySig: nonce'
  says: 'the same delegateBySig with a wrong nonce reverts: the recovered signer''s nonce is checked'
  for:
  - what
- id: gov
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  fn: governance()(address)
  is: '0xAa9E20bAb58d013220D632874e9Fe44F8F971e4d'
  says: the token's governance is the same key that owns the migrator
  for:
  - what
- id: mint-gov
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  data: '0xa0712d680000000000000000000000000000000000000000000000000000000000000001'
  from: '0xaa9e20bab58d013220d632874e9fe44f8f971e4d'
  is: 0x
  says: governance can mint new RLR
  for:
  - what
- id: mint-other
  call: '0xb60c63c5e408c434fc2338cb6b97b72c5f967284'
  data: '0xa0712d680000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: anyone else cannot mint
  for:
  - notes
- id: gov-nonce
  nonce: '0xaa9e20bab58d013220d632874e9fe44f8f971e4d'
  min: 3000
  says: 'the governance key has sent thousands of transactions: a live key'
  for:
  - what
- id: mig-rlr
  call: '0x5ae3d77e5ed48f8cc88bb9eabce9e41d954ec86d'
  fn: RLR()(address)
  is: '0xB60C63c5E408c434Fc2338CB6B97b72C5F967284'
  says: the migrator pays out this RLR token
  for:
  - notes
- id: mig-recover
  source: '0x5ae3d77e5ed48f8cc88bb9eabce9e41d954ec86d'
  file: Users/akshaycm/Documents/relay3r.network/contracts/TokenMigrator.sol
  lines:
  - 61
  - 62
  has: IERC20(tokenAddress).transfer(msg.sender, getTokenBalance(tokenAddress));
  says: the migrator's owner can take out all its RLR at any time
  for:
  - evidence-2
  - what
- id: mig-owner-swap
  source: '0x5ae3d77e5ed48f8cc88bb9eabce9e41d954ec86d'
  file: Users/akshaycm/Documents/relay3r.network/contracts/TokenMigrator.sol
  line: 38
  has: require((!SwapPaused || _msgSender() == owner()),"Swap is paused");
  says: the owner can swap even while the swap is paused
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b60c63c5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/title/action: a migrated holder also loses delegateBySig (ECDSA only); the card should
    name permit and delegateBySig, with approve and delegate as the direct calls; what-2/evidence-2: reopening understated;
    it should say the same key, as token governance, can mint RLR and, as migrator owner, can swap while paused
    or recoverERC20 all RLR, besides unpauseSwap (the card was edited after this answer)'
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Relayer (RLR) token, unverified, judged from calls at the block: permit and delegateBySig take only
    ECDSA, no ERC-1271; a holder whose account takes real code loses both and keeps approve and delegate. INFORMATIONAL
    PQ-19; dormant (a migrator with a paused swap holds all but 35 RLR). Refuter objected on two points, both agreed
    and corrected with its checks: the card now names delegateBySig, and the one live key that owns the migrator
    and governs RLR can unpause, swap while paused, withdraw the RLR or mint.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, permit-wrong and code-ok show ECDSA-only permit; approve-ok/delegate-ok keep direct paths; paused, mig-owner and balances back the dormant state stated"
  claims: "ff261d6f7a15fef43e135832065496f2be40a6bd8b3607620e7470f60ce88635"
related: []
---

## What happens

RLR holders can approve or delegate votes by ECDSA signature (permit, delegateBySig) or by a direct call. Dormant: a migrator with a paused swap holds all RLR but 35. One live key owns it and governs RLR: it can unpause, swap, withdraw or mint. Holders with real code lose both signed paths.

## Evidence

- [permit](https://etherscan.io/address/0xb60c63c5e408c434fc2338cb6b97b72c5f967284#code) accepts the owner's ECDSA signature, refuses another owner's, and never asks the owner's account.
- The [token migrator](https://etherscan.io/address/0x5ae3d77e5ed48f8cc88bb9eabce9e41d954ec86d#code) holds 109,965 of 110,000 RLR; its owner can unpause its swap, swap while paused or take the RLR out.

## Reviewer notes

### Mechanism

The code is unverified; it is judged from calls at the block. permit (selector d505accf) builds an EIP-712 digest from PERMIT_TYPEHASH, DOMAIN_TYPEHASH, the name Relayer, chain id 1 and this address, recovers the signer with ECDSA and requires it to equal the owner: a signature by key 1 for its own address succeeds, the same signature naming another owner reverts with 'permit: unauthorized', and it still succeeds when the owner's account is given code that reverts, so the account is never asked. approve and delegate act for the caller with no signature. delegateBySig (c3cda520) recovers a signer and delegates that signer's votes; a random signature passes for whatever address it recovers. Holdings: totalSupply is 110,000 RLR; the migrator 0x5ae3d77e holds 109,965 and the token itself 35 (job credits), which sum to the supply. The migrator's swapTokens requires SwapPaused false unless the owner calls it (TokenMigrator.sol line 38); slot 0 shows SwapPaused and BurnOnSwap set; unpauseSwap (line 53) and recoverERC20 (line 61) are onlyOwner; its owner is an EOA with no code and nonce 3,685 at the block. Under EIP-8151 a holder whose account takes real code recovers no address, so its permit is refused; an EIP-7702 delegation keeps working (the key-1 address carries one at the block and its permit succeeds).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the code, and permit succeeds with reverting code at the owner.
- Ruled out: Losing a right: approve and delegate succeed as direct calls from the holder.
- Ruled out: Other holders: the migrator and the token itself hold the whole supply at the block, so no person can use permit today.
- Ruled out: Copies: the dossier lists none for this address; this card covers this address only.
- Ruled out: A rated issue: the scan shows no fixed gas amount and no replay of this code; delegateBySig is the same kind of shortcut as permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
