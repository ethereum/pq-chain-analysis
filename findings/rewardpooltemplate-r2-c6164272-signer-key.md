---
id: rewardpooltemplate-r2-c6164272-signer-key
format: 2
title: "Reward pool pays claims on one fixed notary's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key claims the pool; the beacon's owner Safe can upgrade the pool."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc6164272365951bd824a24502d26556526044eac"
  name: "RewardPoolTemplate_R2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc6164272365951bd824a24502d26556526044eac#code
  proxy_of: "0xd4cefbb09308b92610977eda6ade2163f50a2cca"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the pool to check a post-quantum notary signature."
evidence_level: source
checks:
- id: "claimfn"
  source: "0xd4cefbb09308b92610977eda6ade2163f50a2cca"
  file: "contracts/upgrades/RewardPoolTemplate_R2.sol"
  line: 178
  has: "function claimTokensFor(uint256 claimId, uint256 amount, uint256 claimBeforeBlock, address account, bytes memory signature) external nonReentrant whenNotPaused override {"
  says: "claimTokensFor is external with only nonReentrant and whenNotPaused, no caller check"
  for: [evidence-1, what, notes]
- id: "recover"
  source: "0xd4cefbb09308b92610977eda6ade2163f50a2cca"
  file: "contracts/upgrades/RewardPoolTemplate_R2.sol"
  line: 182
  has: "require(ECDSAUpgradeable.recover(messageHash, signature) == _transactionNotary, \"bad signature\");"
  says: "the signature is recovered with ECDSA and must equal the stored notary"
  for: [evidence-1, what, justification, action, notes]
- id: "transfer"
  source: "0xd4cefbb09308b92610977eda6ade2163f50a2cca"
  file: "contracts/upgrades/RewardPoolTemplate_R2.sol"
  line: 188
  has: "_transfer(address(this), account, amount);"
  says: "a passing claim moves the amount of the pool's token from the pool to the named account"
  for: [what]
- id: "initwrite"
  source: "0xd4cefbb09308b92610977eda6ade2163f50a2cca"
  file: "contracts/upgrades/RewardPoolTemplate_R2.sol"
  lines: [58, 60]
  has: "_transactionNotary = transactionNotary;"
  says: "the notary is written in __RewardPool_init, called from initialize"
  for: [evidence-2, justification, notes]
- id: "initdone"
  call: "0xc6164272365951bd824a24502d26556526044eac"
  fn: "initialize(string,string,uint8,address,address,address,uint16)()"
  args: ["x", "x", 1, "0x00000000000000000000000000000000000000aa", "0x00000000000000000000000000000000000000bb", "0x00000000000000000000000000000000000000cc", 1]
  reverts_with: "Initializable: contract is already initialized"
  says: "initialize reverts: the pool is already initialized"
  for: [evidence-2, justification]
- id: "notary"
  call: "0xc6164272365951bd824a24502d26556526044eac"
  fn: "getTransactionNotary()(address)"
  is: "0x098c562c57330edef0b4b906da54951569c181dc"
  says: "the stored notary is 0x098c562c...81dc"
  for: [what]
- id: "paused"
  call: "0xc6164272365951bd824a24502d26556526044eac"
  fn: "paused()(bool)"
  is: false
  says: "the pool is not paused"
  for: [what]
- id: "badsig"
  call: "0xc6164272365951bd824a24502d26556526044eac"
  data: "0xd2d7cd3f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e0ff000000000000000000000000c6164272365951bd824a24502d26556526044eac00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "bad signature"
  says: "a claim with a wrong signature passes the pause and expiry guards and reverts at the notary comparison"
  for: [what, justification, action]
- id: "held"
  call: "0xc6164272365951bd824a24502d26556526044eac"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc6164272365951bd824a24502d26556526044eac"]
  is: 4564435999987
  says: "the pool holds 4,564,435,999,987 base units of its own token"
  for: [what]
- id: "decimals"
  call: "0xc6164272365951bd824a24502d26556526044eac"
  fn: "decimals()(uint8)"
  is: 10
  says: "the token has 10 decimals, so the pool holds about 456 tokens"
  for: [what]
- id: "name"
  call: "0xc6164272365951bd824a24502d26556526044eac"
  fn: "name()(string)"
  is: "Ankr Bonded DOT Parachain GLMR"
  says: "the token at this address names itself Ankr Bonded DOT Parachain GLMR"
  for: [what]
- id: "beacon"
  storage: "0xc6164272365951bd824a24502d26556526044eac"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x000000000000000000000000d41ea7e3dcce926e1d79680a69994ac7fbffae9a"
  says: "the EIP-1967 beacon slot holds beacon 0xd41ea7e3"
  for: [evidence-2, justification, notes]
- id: "beaconowner"
  call: "0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a"
  fn: "owner()(address)"
  is: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  says: "the beacon's owner is 0xa3464e1b"
  for: [evidence-2, justification]
- id: "safethreshold"
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the beacon owner is a Safe that needs 3 signatures"
  for: [evidence-2, justification, notes]
- id: "beaconupgrade"
  call: "0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a"
  data: "0x3659cfe6000000000000000000000000d4cefbb09308b92610977eda6ade2163f50a2cca"
  from: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  is: "0x"
  says: "upgradeTo(address) on the beacon succeeds when the Safe 0xa3464e1b sends it"
  for: [evidence-2, justification, notes]
- id: "beacondeny"
  call: "0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a"
  data: "0x3659cfe6000000000000000000000000d4cefbb09308b92610977eda6ade2163f50a2cca"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "Ownable: caller is not the owner"
  says: "upgradeTo(address) on the beacon reverts for any other sender"
  for: [evidence-2, justification]
- id: "beaconimpl"
  call: "0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a"
  fn: "implementation()(address)"
  is: "0xd4cefbb09308b92610977eda6ade2163f50a2cca"
  says: "the beacon points at RewardPoolTemplate_R2 0xd4cefbb0"
  for: [justification]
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
  note: "tools/verify_card.py, another model, from --prepare: claimTokensFor (178-188) pays any account any amount on _transactionNotary's ECDSA signature; unpaused; the Safe owning the beacon upgrades it (beaconupgrade passes, beacondeny reverts)"
  claims: "8b9264776f203671f6f275c464ebfbb3c7c595f93ca93f94f6f6d3eca3cae428"
related:
- rewardpooltemplate-r2-c6164272-signer-upgrade-only
---

## What happens

This pool pays its token to whoever a claim names, when one notary key signed the claim with ECDSA. Any account may submit it. A quantum attacker who derives that key can claim everything the pool holds.

## Evidence

- [claimTokensFor](https://etherscan.io/address/0xd4cefbb09308b92610977eda6ade2163f50a2cca#code) has no caller check and requires the recovered signer to equal the stored notary.
- The notary is written in [initialization](https://etherscan.io/address/0xd4cefbb09308b92610977eda6ade2163f50a2cca#code), which is locked; the beacon's owner is a Safe needing 3 signatures, which can upgrade it.

## Reviewer notes

### Mechanism

claimTokensFor (178) reads no msg.sender, hashes the pool, the claim id, the amount, the last block and the account, recovers the signer with OpenZeppelin ECDSA (182), requires _transactionNotary and transfers the token. Only initialize writes the notary. The address is a beacon proxy whose beacon belongs to a Safe needing three signatures. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 833 bytes
- EIP-1967 beacon slot at block 26,700,000: beacon 0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a, implementation() 0xd4cefbb09308b92610977eda6ade2163f50a2cca
- owner() of the beacon at block 26,700,000: 0xa3464e1b86ee6941a600f9f69c61a47322af918f
- Sourcify for 0xc6164272365951bd824a24502d26556526044eac: verified, name BeaconProxy
- Sourcify for 0xd4cefbb09308b92610977eda6ade2163f50a2cca: verified, name RewardPoolTemplate_R2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: claimTokensFor has none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): one notary signature claims any amount for any account, so the whole balance; dropped a last-claim block that no check backs; the Safe's beacon upgrade is the fix, so MEDIUM stands.
