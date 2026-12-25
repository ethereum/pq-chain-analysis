---
id: contract-c10f8792-signer-quorum
format: 2
title: "Bridge pays batches on seven of ten relayers' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Seven forged keys pay out the safe; the proxy admin can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc10f8792926dc85feded347c245d41be7818cdf0#code
  proxy_of: "0x10530280f2751773e1909079604d2c806a02d105"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbbea88f8974c754d4182dd01d3bd36e03719f370"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum relayer signatures."
evidence_level: bytecode
checks:
- id: "relayers"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "getRelayers()(address[])"
  is: ["0xC20291c893EFcb737e7d83D2DA00eD9482a90367", "0xbF1d834c3878857987Cc715A03A2136e530ba117", "0xE5f085Baef52c864fa002aFb4ca43d13D7a07874", "0x1eefBE434ddBf6c3B13Ad030105862f5a52F49da", "0xFFB0b190b8b0cd861fa5F9485F673addaA44b761", "0x719C80f0eCaa94B96c1404A6886b570Dd266b2A0", "0xb8Ae5fB88E0EFB17cA5572a97334a89BB761886C", "0x64a5579Db74fA934f5B64489F9CaeC98Ea4C6370", "0x4e14d424D44B55670e04808B29447b343612336E", "0x197018843776e2465E2335f796779BE5012B7949"]
  says: "ten relayer addresses are stored at the block"
  for: [evidence-2, what]
- id: "quorum"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "quorum()(uint256)"
  is: 7
  says: "seven relayer signatures are required"
  for: [evidence-2, what, justification, action]
- id: "paused"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for: [evidence-2, what]
- id: "admin"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "admin()(address)"
  is: "0x60745fCA64C92c0aBAC5b1bed145204FBF1e9d85"
  says: "the contract's admin is 0x6074…, one account"
  for: [evidence-3]
- id: "add-ok"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "addRelayer(address)()"
  args: ["0x1111111111111111111111111111111111111111"]
  from: "0x60745fCA64C92c0aBAC5b1bed145204FBF1e9d85"
  is: "0x"
  says: "the admin can add a relayer"
  for: [what]
- id: "add-no"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "addRelayer(address)()"
  args: ["0x1111111111111111111111111111111111111111"]
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Access Control: sender is not Admin"
  says: "any other account cannot add a relayer"
  for: [evidence-3]
- id: "remove-ok"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "removeRelayer(address)()"
  args: ["0x197018843776e2465E2335f796779BE5012B7949"]
  from: "0x60745fCA64C92c0aBAC5b1bed145204FBF1e9d85"
  is: "0x"
  says: "the admin can remove a relayer"
  for: [what]
- id: "remove-no"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "removeRelayer(address)()"
  args: ["0x197018843776e2465E2335f796779BE5012B7949"]
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Access Control: sender is not Admin"
  says: "any other account cannot remove a relayer"
  for: [evidence-3]
- id: "relayer-gate"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])()"
  args: [[], [], [], [], 999999, ["0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]]
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Access Control: sender is not Relayer"
  says: "only a relayer can submit a batch"
  for: [what]
- id: "short"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])()"
  args: [[], [], [], [], 999998, []]
  from: "0xC20291c893EFcb737e7d83D2DA00eD9482a90367"
  reverts_with: "Not enough signatures to achieve quorum"
  says: "a batch with fewer than seven signatures is refused"
  for: [what, justification, action]
- id: "quorum-check"
  call: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  fn: "executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])()"
  args: [[], [], [], [], 999999, ["0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]]
  from: "0xC20291c893EFcb737e7d83D2DA00eD9482a90367"
  reverts_with: "Quorum was not met"
  says: "seven signatures that recover to no relayer do not reach the quorum"
  for: [evidence-1, what]
- id: "ecrecover"
  bytecode: "0x10530280f2751773e1909079604d2c806a02d105"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ECDSA recovery precompile with all gas forwarded"
  for: [evidence-1, what]
- id: "exec"
  selector: "0x10530280f2751773e1909079604d2c806a02d105"
  fn: "executeTransfer(address[],address[],uint256[],uint256[],uint256,bytes[])"
  says: "the batch entry point takes an array of signatures"
  for: [what]
- id: "proxy-admin"
  storage: "0xc10f8792926dc85feded347c245d41be7818cdf0"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000bbea88f8974c754d4182dd01d3bd36e03719f370"
  says: "the proxy's admin contract is 0xbbea…f370"
  for: [justification, action, notes]
- id: "upgrader"
  call: "0xbbea88f8974c754d4182dd01d3bd36e03719f370"
  fn: "owner()(address)"
  is: "0x60745fca64c92c0abac5b1bed145204fbf1e9d85"
  says: "the admin contract's owner is 0x6074…9d85"
  for: [justification, action, notes]
- id: "do-upgrade"
  call: "0xbbea88f8974c754d4182dd01d3bd36e03719f370"
  data: "0x9623609d000000000000000000000000c10f8792926dc85feded347c245d41be7818cdf000000000000000000000000010530280f2751773e1909079604d2c806a02d10500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x60745fca64c92c0abac5b1bed145204fbf1e9d85"
  is: "0x"
  says: "an upgrade of this proxy passes when 0x6074…9d85 calls the admin contract"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xbbea88f8974c754d4182dd01d3bd36e03719f370"
  data: "0x9623609d000000000000000000000000c10f8792926dc85feded347c245d41be7818cdf000000000000000000000000010530280f2751773e1909079604d2c806a02d10500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "admin-eoa"
  code: "0x60745fca64c92c0abac5b1bed145204fbf1e9d85"
  is: empty
  says: "the admin is an account without code"
  for: [evidence-3, notes]
- id: "admin-live"
  nonce: "0x60745fca64c92c0abac5b1bed145204fbf1e9d85"
  is: 184
  says: "the admin has sent 184 transactions"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeTransfer needs a relayer sender and 7 signatures from the 10 stored relayers (short and quorum-check revert); unpaused; the admin, a live account, owns the proxy admin (do-upgrade)"
  claims: "e0eb7859179a0636e544acd7149e57287856423452d165b11d79a8f7e82edd47"
related:
- contract-c10f8792-rotate-signer-before-migrating
---

## What happens

This bridge pays a batch of transfers from a linked safe when seven of its ten relayers sign it with ECDSA. A quantum attacker who derives seven of those keys can sign batches that pay everything in the safe to any address.

## Evidence

- The [code behind the proxy](https://etherscan.io/address/0x10530280f2751773e1909079604d2c806a02d105#code) recovers each batch signature with ECDSA; seven signatures that recover to no relayer revert with 'Quorum was not met'.
- [The bridge's state](https://etherscan.io/address/0xc10f8792926dc85feded347c245d41be7818cdf0#readContract) holds ten relayers and a quorum of seven, and it is not paused.
- [The admin](https://etherscan.io/address/0x60745fca64c92c0abac5b1bed145204fbf1e9d85) is one account with no code; a call from any other account to add or remove a relayer reverts 'Access Control: sender is not Admin'.

## Reviewer notes

### Mechanism

Unverified code. executeTransfer (0x51db0518) needs an unpaused bridge, a relayer as caller, quorum() signatures (7) and an unused batch id, recovers each signature over the eth-signed batch hash with ecrecover, counts distinct relayers and calls transfer on the safe for each entry. The admin adds and removes relayers. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,159 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x10530280f2751773e1909079604d2c806a02d105
- EIP-1967 admin slot at block 26,700,000: 0xbbea88f8974c754d4182dd01d3bd36e03719f370
- Sourcify for 0xc10f8792926dc85feded347c245d41be7818cdf0: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0x10530280f2751773e1909079604d2c806a02d105: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a stranger sending a batch: the caller must be a relayer, whose key is as exposed.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): seven relayers sign a batch paying any recipients from the safe; the admin, a live account, upgrades the bridge, so MEDIUM stands.
