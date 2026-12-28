---
id: affiliatepayoutregistry-87627542-signer-upgrade-only
format: 2
title: "Affiliates' USDC rewards lock if the one prover key takes real code"
status: confirmed
severity: HIGH
justification: "If the key takes real code, affiliates can't claim the USDC they earned; only the live admin's upgrade prevents it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x876275421e91039328be3f8c0351b8baa3716976'
  name: AffiliatePayoutRegistry
  code: verified
  code_url: https://etherscan.io/address/0x775f797c59b3ea94efe2a11dc0908abc567ab77f#code
  proxy_of: '0x775f797c59b3ea94efe2a11dc0908abc567ab77f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x290e56f47ab8ff3e5d67b230f19fd72aea462eb5'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Upgrade the registry to code that can replace the prover key before that key's account moves to real code.
evidence_level: source
checks:
- id: operator-withdraw
  source: '0x775f797c59b3ea94efe2a11dc0908abc567ab77f'
  file: contracts/affiliate/AffiliatePayoutRegistry.sol
  lines: [317, 321]
  has: "_rewardToken.safeTransfer(msg.sender, _rewardToken.balanceOf(address(this)));"
  says: "the operator role can take the registry's whole USDC balance for itself; no other function outside a claim sends funds"
  for: [notes]
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x876275421e91039328be3f8c0351b8baa3716976']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: held-token-1
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0x876275421e91039328be3f8c0351b8baa3716976']
  is: '0'
  says: "it holds no USDC at the block"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: 4 received"
  for: [notes]
- id: claim
  source: '0x775f797c59b3ea94efe2a11dc0908abc567ab77f'
  file: contracts/affiliate/AffiliatePayoutRegistry.sol
  lines:
  - 265
  - 267
  has: require(verifySignature(msg.sender, signature), "Incorrect prover");
  says: claimRewards requires a signature that verifySignature accepts for the caller
  for:
  - evidence-1
  - what
- id: verify
  source: '0x775f797c59b3ea94efe2a11dc0908abc567ab77f'
  file: contracts/affiliate/AffiliatePayoutRegistry.sol
  lines:
  - 416
  - 420
  has: return signer == _proverAddress;
  says: verifySignature recovers the EIP-712 signature with ECDSA and compares it only with the stored prover
  for:
  - evidence-1
  - justification
  - what
- id: init-write
  source: '0x775f797c59b3ea94efe2a11dc0908abc567ab77f'
  file: contracts/affiliate/AffiliatePayoutRegistry.sol
  lines:
  - 171
  - 191
  has: _proverAddress = proverAddress_;
  says: the prover is written in initialize, an initializer
  for:
  - action
  - evidence-1
  - what
- id: init-again
  call: '0x876275421e91039328be3f8c0351b8baa3716976'
  fn: initialize(address,uint256,uint256,address,address)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1
  - 1
  - '0x8f4dbe215b58427afe837f06267c8194deefbe19'
  - '0x8f4dbe215b58427afe837f06267c8194deefbe19'
  from: '0x8f4dbe215b58427afe837f06267c8194deefbe19'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize called again by the owner reverts, so it cannot set a new prover
  for:
  - action
  - evidence-1
  - what
- id: prover
  storage: '0x876275421e91039328be3f8c0351b8baa3716976'
  slot: '0x12f'
  is: '0x0000000000000000000000009fd4e0bfcc2f835c1a604f052e482356b15648a8'
  says: the stored prover is 0x9fd4e0bfcc2f835c1a604f052e482356b15648a8
  for:
  - justification
  - what
- id: prover-code
  code: '0x9fd4e0bfcc2f835c1a604f052e482356b15648a8'
  is: empty
  says: the prover account has no code at the block
  for:
  - notes
- id: token
  storage: '0x876275421e91039328be3f8c0351b8baa3716976'
  slot: '0x132'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the reward token is 0xa0b8...eb48
  for:
  - evidence-3
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the reward token's symbol is USDC
  for:
  - evidence-3
  - what
- id: usdc-dec
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: 6
  says: the reward token has 6 decimals
  for:
  - evidence-3
- id: pa-of
  call: '0x290e56f47ab8ff3e5d67b230f19fd72aea462eb5'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x876275421e91039328be3f8c0351b8baa3716976'
  is: '0x290e56f47ab8ff3e5d67b230f19fd72aea462eb5'
  says: 0x290e...2eb5 is the proxy's admin
  for:
  - evidence-2
- id: pa-owner
  call: '0x290e56f47ab8ff3e5d67b230f19fd72aea462eb5'
  fn: owner()(address)
  is: '0x8f4dbe215b58427afe837f06267c8194deefbe19'
  says: the proxy admin is owned by 0x8f4d...be19
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-plain
  code: '0x8f4dbe215b58427afe837f06267c8194deefbe19'
  is: empty
  says: "the account that can upgrade is a plain key"
  for: [action, justification, notes]
- id: owner-nonce
  nonce: '0x8f4dbe215b58427afe837f06267c8194deefbe19'
  is: 984
  says: the admin's owner has sent 984 transactions
  for:
  - evidence-2
- id: upgrade-ok
  call: '0x290e56f47ab8ff3e5d67b230f19fd72aea462eb5'
  data: '0x99a88ec4000000000000000000000000876275421e91039328be3f8c0351b8baa3716976000000000000000000000000775f797c59b3ea94efe2a11dc0908abc567ab77f'
  from: '0x8f4dbe215b58427afe837f06267c8194deefbe19'
  is: 0x
  says: upgrade(proxy, implementation) called from the admin's owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-others
  call: '0x290e56f47ab8ff3e5d67b230f19fd72aea462eb5'
  data: '0x99a88ec4000000000000000000000000876275421e91039328be3f8c0351b8baa3716976000000000000000000000000775f797c59b3ea94efe2a11dc0908abc567ab77f'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: upgrade called from another address reverts
  for:
  - evidence-2
- id: claimed
  call: '0x876275421e91039328be3f8c0351b8baa3716976'
  fn: totalClaimed()(uint256)
  is: 36025724428
  says: affiliates have claimed 36,025,724,428 base units of the reward token
  for:
  - evidence-3
  - justification
  - what
- id: total
  call: '0x876275421e91039328be3f8c0351b8baa3716976'
  fn: getTotalAffiliateRewards()(uint256)
  is: 36025724428
  says: the rewards recorded over all rounds equal what was claimed
  for:
  - evidence-3
  - justification
  - what
- id: pending
  call: '0x876275421e91039328be3f8c0351b8baa3716976'
  fn: getPendingRewards()(uint256)
  is: 0
  says: no ended round waits for a reward deposit
  for:
  - evidence-3
  - what
- id: "who-sends"
  source: "0x775f797c59b3ea94efe2a11dc0908abc567ab77f"
  file: "contracts/affiliate/AffiliatePayoutRegistry.sol"
  line: 267
  has: "require(verifySignature(msg.sender, signature), \"Incorrect prover\");"
  says: "claimRewards acts for its sender: affiliates send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-87627542, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Added row (proxy running 0x775f797c). Moved to signer-upgrade-only, INFORMATIONAL: AffiliatePayoutRegistry
    pays only on a signature from the prover key set once in initialize (slot 303); no function replaces it, but
    the ProxyAdmin owner (live EOA, 984 txs, also owns the registry) can upgrade, which passes at the block. Dormant:
    all 36,025.72 USDC of rewards claimed, 0 held; the owner could open a new round. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "6295411541f030b81bf4f66efbf19a2d1c7ecaeb48fbe8105c5f84e08e5fd73b"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks match prover signature, claimed total, no pending rewards and live upgrade path."
  claims: "b14d68358451f9b8875f344d5dcfa82ee6fe62bcc26b21acf15a1c74ad20963f"
related: []
---

## What happens

This registry pays affiliates the USDC they earned on a presale only on a signature from one stored prover key. If the prover's account takes real code, every reward recorded here locks, and affiliates can't make it vouch. Only an upgrade replaces the key. All rewards recorded so far are claimed.

## Evidence

- [claimRewards](https://etherscan.io/address/0x775f797c59b3ea94efe2a11dc0908abc567ab77f#code) pays only if the signature recovers to the prover, which only initialize sets.
- The [proxy admin](https://etherscan.io/address/0x290e56f47ab8ff3e5d67b230f19fd72aea462eb5#readContract)'s owner, a key that has sent 984 transactions, can upgrade the code.
- Affiliates have [claimed](https://etherscan.io/address/0x876275421e91039328be3f8c0351b8baa3716976#readProxyContract) 36,025.72 USDC, every reward the registry recorded; none is pending.

## Reviewer notes

### Mechanism

The proxy runs AffiliatePayoutRegistry. claimRewards (line 265) requires verifySignature(msg.sender, signature) (line 267), which hashes VerifiedAffiliate(wallet) under EIP-712, recovers it with OpenZeppelin ECDSA and compares the result with _proverAddress (lines 416-420). _proverAddress (storage slot 303, 0x12f, of the proxy, 0x9fd4...48a8, no code and nonce 0 at the block) is written only in initialize (line 191); the other owner functions set rounds, the reward percentage and the minimum deposit. initialize reverts as already initialized. Under EIP-8151 a prover account with real code recovers nothing, so every claim reverts. The proxy is a TransparentUpgradeableProxy whose ProxyAdmin 0x290e...2eb5 is owned by 0x8f4d...be19, an EOA with nonce 984; upgrade from it succeeds in an eth_call. That EOA is also the registry owner and holds DEFAULT_ADMIN_ROLE, OPERATOR_ROLE and VITREUS_PRESALE_ROLE. At the block: not paused; 11 rounds, all unlocked, the last ending 2024-04-01; totalClaimed equals getTotalAffiliateRewards (36,025,724,428 base units of USDC, 6 decimals); getPendingRewards is 0. The registry is dormant, but the owner can open a new round and register deposits. Amended text: affiliates need the key's signature and lose the reward claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Rated HIGH: rewards are paid only on the prover's signature. The operator role can withdraw the balance, which is its own choice and no way out for affiliates; the ProxyAdmin's owner is live and can upgrade.

### Checks

- Holds at the block: no ETH, and of the 4 tokens ever sent to it, only two that advertise a website; it holds no USDC.
- Ruled out: a function that replaces the prover: none writes _proverAddress except initialize (line 191), which reverts when called again.
- Ruled out: a closed path: the owner (an EOA with nonce 984) can create rounds and holds the presale and operator roles, so new rewards can be recorded and claimed again.
- Ruled out: a signature checked again after others relied on it: rewards accrue through registerDeposit without any signature, every recorded reward is claimed at the block and the operator role can withdraw the balance (line 317), so nothing an affiliate relies on is pending.
- Ruled out: a failure with nobody migrating: OpenZeppelin ECDSA forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH: rewards leave only on the prover's signature, and an operator's sweep is no way out for affiliates (the census on #6058).
- 2026-12-28: #6034: a check reads what it holds.
