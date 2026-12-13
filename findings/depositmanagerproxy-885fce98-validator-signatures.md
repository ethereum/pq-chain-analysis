---
id: depositmanagerproxy-885fce98-validator-signatures
format: 2
title: Shibarium's plasma deposit manager pays exits on forgeable checkpoint votes
status: confirmed
severity: MEDIUM
justification: A forged checkpoint proves fake exits that it pays; the fix needs an upgrade and post-quantum checkpoint keys.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x885fce983b6a01633f764325b8c3c5d31032c995"
  name: "DepositManagerProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x885fce983b6a01633f764325b8c3c5d31032c995#code
  proxy_of: "0x79a674d373551e6cfd22b2ed65cc1ac09250f430"
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Shibarium checkpoints to post-quantum validator signatures or a proof, and upgrade the checkpoint check to trust it.
evidence_level: source
checks:
- id: impl
  call: '0x885fce983b6a01633f764325b8c3c5d31032c995'
  fn: implementation()(address)
  is: '0x79a674d373551e6cfd22b2ed65cc1ac09250f430'
  says: the proxy runs DepositManager 0x79a674d3
  for:
  - proxy_of
- id: upgrade
  source: '0x885fce983b6a01633f764325b8c3c5d31032c995'
  file: DepositManagerProxy.sol
  line: 1123
  has: function updateImplementation(address _newProxyTo) public onlyOwner {
  says: the owner can point the proxy at new code
  for:
  - action
  - upgradeable
  - justification
- id: owner-nonce
  nonce: '0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96'
  is: 416
  says: the owner is one key that has sent transactions
  for:
  - notes
- id: owner-code
  code: '0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: pays
  source: '0x79a674d373551e6cfd22b2ed65cc1ac09250f430'
  file: DepositManager.sol
  lines:
  - 1484
  - 1498
  has: ') external isPredicateAuthorized {'
  says: transferAssets pays out to any user a registered predicate names
  for:
  - what
  - evidence-1
- id: pays-erc20
  source: '0x79a674d373551e6cfd22b2ed65cc1ac09250f430'
  file: DepositManager.sol
  line: 1496
  has: require(IERC20(_token).transfer(_user, _amountOrNFTId), "TRANSFER_FAILED");
  says: an ERC-20 leaves the deposit manager to the exitor
  for:
  - what
  - evidence-1
- id: bone-predicate
  call: '0xf486e3b6a432bdd6edaae85a565cd7682a7862bb'
  fn: isTokenMappedAndGetPredicate(address)(address)
  args:
  - '0x9813037ee2218799597d83d4a5b6f3b6778218d9'
  is: '0xdaf14950155df895e9d0fd2521d05477d26f462c'
  says: BONE is mapped to the burn-only ERC-20 predicate
  for:
  - evidence-1
  - notes
- id: burn-exit
  source: '0xdaf14950155df895e9d0fd2521d05477d26f462c'
  file: contracts/root/predicates/ERC20PredicateBurnOnly.sol
  lines:
  - 34
  - 45
  has: withdrawManager.verifyInclusion(
  says: a burn exit is proved through the withdraw manager's inclusion check
  for:
  - what
  - evidence-2
- id: exit-checkpoint
  source: '0xd12b1d5f28736ce0bfd9330f5595d3ffe6e01a97'
  file: contracts/root/withdrawManager/WithdrawManager.sol
  line: 422
  has: (bytes32 headerRoot, uint256 startBlock, , uint256 createdAt, ) = rootChain.headerBlocks(headerNumber);
  says: inclusion is checked only against the checkpoint root RootChain stored
  for:
  - what
  - evidence-2
- id: rootchain
  call: '0x885fce983b6a01633f764325b8c3c5d31032c995'
  fn: rootChain()(address)
  is: '0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9'
  says: the deposit manager belongs to the RootChain 0xd46042f5 that stores Shibarium checkpoints
  for:
  - evidence-2
- id: recovery
  source: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  file: contracts/staking/stakeManager/StakeManager.sol
  lines:
  - 533
  - 553
  has: address signer = ECVerify.ecrecovery(voteHash, sigs[i]);
  says: the stake manager recovers each checkpoint vote with ECDSA
  for:
  - action
  - what
  - evidence-2
  - justification
- id: threshold
  source: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 748
  has: require(signedStakePower >= currentTotalStake.mul(2).div(3).add(1), "2/3+1 non-majority!");
  says: a checkpoint needs votes worth two thirds of the stake plus one
  for:
  - what
  - evidence-2
- id: bone
  call: '0x9813037ee2218799597d83d4a5b6f3b6778218d9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x885fce983b6a01633f764325b8c3c5d31032c995'
  is: 12457811756279449377570614
  says: the deposit manager holds about 12.46 million BONE
  for:
  - what
  - whose
  - evidence-3
- id: bone-symbol
  call: '0x9813037ee2218799597d83d4a5b6f3b6778218d9'
  fn: symbol()(string)
  is: BONE
  says: the token is BONE
  for:
  - evidence-3
- id: team-list
  ref: https://github.com/shibaone/static/blob/478dc9ea6276ec61621cde26273e275c776c7818/network/mainnet/shibarium/index.json
  says: the Shibarium team's own mainnet address list names this address DepositManagerProxy
  for:
  - what
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferAssets pays predicate-named exitors; the burn-only predicate proves exits against RootChain checkpoints the stake manager accepts on ECDSA votes"
  claims: "cac9d67615540689fa4fd5ad9d120e537486e9023fae35ea1a7f7ecd7c281054"
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferAssets pays predicate-named exitors; the burn-only predicate proves exits against RootChain checkpoints the stake manager accepts on ECDSA votes"
  claims: "e08355dada1c51cd82d7aacdb9d0dea7f2380dd4cb3221f6445a5f3e0f62eac6"
related:
- stakemanagerproxy-65218a41-checkpoint-validator-keys
---

## What happens

This contract holds what users bridged to Shibarium through its plasma bridge, about 12.46 million BONE, and pays it out on exits proven against checkpoints. Checkpoints pass when validators holding two thirds of the stake sign with ECDSA, so forged keys prove fake exits it pays.

## Evidence

- The [deposit manager](https://etherscan.io/address/0x79a674d373551e6cfd22b2ed65cc1ac09250f430#code) transfers a token to whoever a registered exit predicate names; BONE's predicate is the [burn-only predicate](https://etherscan.io/address/0xdaf14950155df895e9d0fd2521d05477d26f462c#code).
- Exits are proved only against the checkpoint root, which the [stake manager](https://etherscan.io/address/0x269c0ebb7a39995db531ccd61d015e431530b87a#code) accepts on ECDSA votes worth two thirds of the stake.
- It holds about 12.46 million [BONE](https://etherscan.io/token/0x9813037ee2218799597d83d4a5b6f3b6778218d9?a=0x885fce983b6a01633f764325b8c3c5d31032c995).

## Reviewer notes

### Mechanism

ERC20PredicateBurnOnly.startExitWithBurntTokens proves a burn on Shibarium through withdrawManager.verifyInclusion, whose checkBlockMembershipInCheckpoint reads only rootChain.headerBlocks(headerNumber) (WithdrawManager.sol 422). processExits then calls the predicate's onFinalizeExit, which calls depositManager.transferAssets; that function requires only that msg.sender is a registered predicate and transfers the mapped token to the exitor (DepositManager.sol 1484-1498). RootChain stores a header only after StakeManager.checkSignatures recovers votes with ECVerify.ecrecovery worth two thirds of the stake plus one. A quantum attacker who derives a quorum of validator keys submits a checkpoint with a root covering an invented burn and exits the BONE. The owner 0xbab4f3e7, one key, upgrades this proxy and, per the stake manager's card, the checkpoint contracts too.

### Checks

- eth_getCode at block 26,600,000: 1,870 bytes; DepositManagerProxy keeps its implementation in its own slot, read through implementation().
- owner() at block 26,600,000: 0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96, an account with no code.
- Sourcify/Blockscout for 0x885fce983b6a01633f764325b8c3c5d31032c995: verified, name DepositManagerProxy
- value at block 26,600,000: 0.00 ETH + 1 priced token = $1; BONE is not priced by the tool, so the header leaves out the 12.46 million BONE.
- The withdraw manager 0x5f683665 holds nothing priced and only routes exits; it is not filed. The PoS bridge's root chain manager path is blocked, as the stake manager's card reads.
- Rated MEDIUM like the stake manager: one known key can upgrade, but the fix also needs post-quantum checkpoint keys.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked for #1403 against verified source; added the reads of the guards and names noted in Checks.
