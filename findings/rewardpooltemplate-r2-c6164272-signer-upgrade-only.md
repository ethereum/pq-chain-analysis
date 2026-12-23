---
id: rewardpooltemplate-r2-c6164272-signer-upgrade-only
format: 2
title: Ankr aDOTp-GLMR claims stop if the notary key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claimants submit the notary's signature; its key is set once and only a beacon upgrade replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6164272365951bd824a24502d26556526044eac'
  name: RewardPoolTemplate_R2
  project: ankr
  code: verified
  code_url: https://etherscan.io/address/0xd4cefbb09308b92610977eda6ade2163f50a2cca#code
  proxy_of: '0xd4cefbb09308b92610977eda6ade2163f50a2cca'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the beacon to a new notary key before the notary's account takes real code; a 7702 delegation keeps
  working.
evidence_level: source
checks:
- id: claimfn
  source: '0xd4cefbb09308b92610977eda6ade2163f50a2cca'
  file: contracts/upgrades/RewardPoolTemplate_R2.sol
  line: 178
  has: function claimTokensFor(uint256 claimId, uint256 amount, uint256 claimBeforeBlock, address account, bytes
    memory signature) external nonReentrant whenNotPaused override {
  says: claimTokensFor is external with only nonReentrant and whenNotPaused, no caller check
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd4cefbb09308b92610977eda6ade2163f50a2cca'
  file: contracts/upgrades/RewardPoolTemplate_R2.sol
  line: 182
  has: require(ECDSAUpgradeable.recover(messageHash, signature) == _transactionNotary, "bad signature");
  says: the signature is recovered with ECDSA and must equal the stored notary
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xd4cefbb09308b92610977eda6ade2163f50a2cca'
  file: contracts/upgrades/RewardPoolTemplate_R2.sol
  line: 188
  has: _transfer(address(this), account, amount);
  says: a passing claim moves the amount of the pool's token from the pool to the named account
  for:
  - what
- id: initwrite
  source: '0xd4cefbb09308b92610977eda6ade2163f50a2cca'
  file: contracts/upgrades/RewardPoolTemplate_R2.sol
  lines:
  - 58
  - 60
  has: _transactionNotary = transactionNotary;
  says: the notary is written in __RewardPool_init, called from initialize
  for:
  - action
  - evidence-2
  - justification
- id: initdone
  call: '0xc6164272365951bd824a24502d26556526044eac'
  fn: initialize(string,string,uint8,address,address,address,uint16)()
  args:
  - x
  - x
  - 1
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000cc'
  - 1
  reverts_with: 'Initializable: contract is already initialized'
  says: 'initialize reverts: the pool is already initialized'
  for:
  - action
  - evidence-2
  - justification
- id: notary
  call: '0xc6164272365951bd824a24502d26556526044eac'
  fn: getTransactionNotary()(address)
  is: '0x098c562c57330edef0b4b906da54951569c181dc'
  says: the stored notary is 0x098c562c...81dc
  for:
  - what
- id: notarycode
  code: '0x098c562c57330edef0b4b906da54951569c181dc'
  is: empty
  says: the notary account has no code at the block
  for:
  - what
- id: paused
  call: '0xc6164272365951bd824a24502d26556526044eac'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - what
- id: badsig
  call: '0xc6164272365951bd824a24502d26556526044eac'
  data: '0xd2d7cd3f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000005f5e0ff000000000000000000000000c6164272365951bd824a24502d26556526044eac00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: bad signature
  says: a claim with a wrong signature passes the pause and expiry guards and reverts at the notary comparison
  for:
  - what
- id: held
  call: '0xc6164272365951bd824a24502d26556526044eac'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc6164272365951bd824a24502d26556526044eac'
  is: 4564435999987
  says: the pool holds 4,564,435,999,987 base units of its own token
  for:
  - what
- id: decimals
  call: '0xc6164272365951bd824a24502d26556526044eac'
  fn: decimals()(uint8)
  is: 10
  says: the token has 10 decimals, so the pool holds about 456 tokens
  for:
  - what
- id: name
  call: '0xc6164272365951bd824a24502d26556526044eac'
  fn: name()(string)
  is: Ankr Bonded DOT Parachain GLMR
  says: the token at this address names itself Ankr Bonded DOT Parachain GLMR
  for:
  - project
  - what
- id: beacon
  storage: '0xc6164272365951bd824a24502d26556526044eac'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x000000000000000000000000d41ea7e3dcce926e1d79680a69994ac7fbffae9a'
  says: the EIP-1967 beacon slot holds beacon 0xd41ea7e3
  for:
  - action
  - evidence-2
  - justification
- id: beaconowner
  call: '0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the beacon's owner is 0xa3464e1b
  for:
  - action
  - evidence-2
  - justification
- id: safethreshold
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: getThreshold()(uint256)
  is: 3
  says: the beacon owner is a Safe that needs 3 signatures
  for:
  - action
  - evidence-2
- id: beaconupgrade
  call: '0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a'
  data: '0x3659cfe6000000000000000000000000d4cefbb09308b92610977eda6ade2163f50a2cca'
  from: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  is: 0x
  says: upgradeTo(address) on the beacon succeeds when the Safe 0xa3464e1b sends it
  for:
  - action
  - evidence-2
  - justification
- id: beacondeny
  call: '0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a'
  data: '0x3659cfe6000000000000000000000000d4cefbb09308b92610977eda6ade2163f50a2cca'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: upgradeTo(address) on the beacon reverts for any other sender
  for:
  - action
  - evidence-2
  - justification
- id: beaconimpl
  call: '0xd41ea7e3dcce926e1d79680a69994ac7fbffae9a'
  fn: implementation()(address)
  is: '0xd4cefbb09308b92610977eda6ade2163f50a2cca'
  says: the beacon points at RewardPoolTemplate_R2 0xd4cefbb0
  for:
  - action
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6164272, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ankr aDOTp-GLMR pool behind a beacon; PQ-17, INFORMATIONAL, unfixed: third-party. Claimants submit
    vouchers of one notary key they cannot make vouch, and only a beacon upgrade by a Safe that needs 3 signatures
    replaces it. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a claim recovers the voucher and compares it with the stored notary; only the locked initializer writes the notary; the beacon's upgrade is the Safe's."
  claims: "6c34835d094683153c5be67ea519137f444218ab9d82f52a6d6f537d0aed9820"
related: []
---

## What happens

Ankr's aDOTp-GLMR pool sends a claim's tokens to any caller who submits a voucher signed by its notary key. If the notary's account takes real code, every voucher fails; claimants cannot make it vouch, and the pool holds 456 unclaimed tokens.

## Evidence

- [claimTokensFor](https://etherscan.io/address/0xd4cefbb09308b92610977eda6ade2163f50a2cca#code) has no caller check and requires the recovered signer to equal the stored notary.
- The notary is written in [initialization](https://etherscan.io/address/0xd4cefbb09308b92610977eda6ade2163f50a2cca#code), which is locked; the beacon's owner is a Safe needing 3 signatures, which can upgrade it.

## Reviewer notes

### Mechanism

The address is a beacon proxy; its beacon 0xd41ea7e3 points at RewardPoolTemplate_R2 (0xd4cefbb0). claimTokensFor (line 178) has only nonReentrant and whenNotPaused: anyone calls it. It hashes (this, claimId, amount, claimBeforeBlock, account), recovers the signer with OpenZeppelin ECDSA (line 182) and requires it to equal _transactionNotary, then moves amount of the pool's own token from the pool to account (line 188). _transactionNotary is written in __RewardPool_init (lines 58-60), called only from initialize, which reverts as already initialized; a text search of the source finds no other write. The notary 0x098c562c is an EOA with no code (nonce 4). The pool is not paused, and a call with a well-formed but wrong signature reaches the check and reverts 'bad signature', so the path is live for new vouchers. Under EIP-8151 a notary with real code recovers nothing, the equality fails and claims revert. The amended text lets the notary vouch only in a transaction that runs its code first; claimants send claimTokensFor and cannot make it vouch, so it is third-party. The beacon is itself a beacon proxy (beacon 0x27ccacc5, logic 0x429ce3e9); at the block its upgradeTo succeeds from its owner, Safe 0xa3464e1b (threshold 3), and reverts for others, so that Safe can point the pool at code with a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the notary: line 182 compares the ECDSA result only.
- Ruled out: a setter for the notary: changeMultiSigWallet (line 126) writes the multisig, toggleTokenBurn and migrateSetInitialSupply write other fields; none writes _transactionNotary.
- Ruled out: a direct path to the same tokens: claimTokenRewards and claimParachainRewards pay rewards on tokens already held, not the claim itself; claim mode is 2 (parachain).
- Ruled out: a rated voucher re-check: the voucher is checked in the call that pays it, and nothing shows a claimant acting on it beforehand; the break needs the notary to move to real code.
- Ruled out: the same notary 0x098c562c also signs claims at Ankr's DOT pool 0x59f767ec (its own card); this card covers only this pool.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
