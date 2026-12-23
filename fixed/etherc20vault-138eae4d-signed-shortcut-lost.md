---
id: etherc20vault-138eae4d-signed-shortcut-lost
format: 2
title: StakeWise vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve stays open and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x138eae4dc1759a3bca7549e17fa6da7566ab7dcc'
  name: EthErc20Vault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46#code
  proxy_of: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  copies: 4
  family: a158aa2f329bb4cce5eee15ec6e5c8a9
  upgradeable: 'yes'
  admin: '0x329d9523655e59668fcdd2a92d6ee472dc958406'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to use approve instead of permit before they move their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  file: contracts/base/ERC20Upgradeable.sol
  line: 99
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 112
  - 115
  has: recoveredAddress != owner
  says: permit reverts unless the recovered address is the owner named in the call, then sets its allowance; there
    is no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 53
  - 55
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  file: contracts/vaults/ethereum/EthErc20Vault.sol
  line: 26
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for:
  - project
  - what
- id: security-deposit
  source: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 143
  - 144
  has: _deposit(address(this), msg.value, address(0));
  says: initialization mints the security deposit's shares to the vault itself
  for:
  - evidence-2
- id: deposit-open
  source: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  file: contracts/vaults/modules/VaultEthStaking.sol
  lines:
  - 34
  - 38
  has: return _deposit(receiver, msg.value, referrer);
  says: anyone can deposit ETH and the shares go to the receiver it names
  for:
  - what
- id: manager-1271
  source: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  file: contracts/vaults/modules/VaultValidators.sol
  lines:
  - 81
  - 87
  has: msg.sender != validatorsManager_ &&
  says: registerValidators accepts the validators manager as caller or through SignatureChecker
  for:
  - notes
- id: checker-1271
  source: '0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 22
  - 26
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: SignatureChecker falls back to ERC-1271 for a signer with code
  for:
  - notes
- id: admin
  call: '0x138eae4dc1759a3bca7549e17fa6da7566ab7dcc'
  fn: admin()(address)
  is: '0x329d9523655e59668FCdd2A92D6eE472DC958406'
  says: the vault's admin, set at initialization
  for:
  - admin
- id: supply
  call: '0x138eae4dc1759a3bca7549e17fa6da7566ab7dcc'
  fn: totalSupply()(uint256)
  is: '1000000000'
  says: the vault's share supply is 1e9 wei (1 gwei)
  for:
  - evidence-2
  - what
- id: self-balance
  call: '0x138eae4dc1759a3bca7549e17fa6da7566ab7dcc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x138eae4dc1759a3bca7549e17fa6da7566ab7dcc'
  is: '1000000000'
  says: the vault itself holds the whole share supply
  for:
  - evidence-2
  - what
- id: no-update-needed
  call: '0x138eae4dc1759a3bca7549e17fa6da7566ab7dcc'
  fn: isStateUpdateRequired()(bool)
  is: 'false'
  says: the vault needs no state update, so the harvest check does not block deposits
  for:
  - what
- id: capacity
  call: '0x138eae4dc1759a3bca7549e17fa6da7566ab7dcc'
  fn: capacity()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the vault's capacity is the maximum, so the cap does not block deposits
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-138eae4d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds only the 1 gwei security deposit, whose shares belong to the vault itself
    and no user; ''users'' funds'' is wrong, leave whose empty at $0 (or say operator) (the card was edited after
    this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. StakeWise EthErc20Vault proxy, verified source; admin added
    with its check. Refuter objection resolved: whose is now empty, since the only shares are the vault''s own security
    deposit; the card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vault share permit requires the ECDSA signer to equal owner, approve direct; admin, supply and deposit state read at the block back the text; whose left empty"
  claims: "d7173dc2033cb8ae0cc69f32e146c0a3c71bbd7dcf424f8ecaf18c211ab1e461"
related: []
---

## What happens

This StakeWise vault lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Deposits are open, but no depositor holds shares yet.

## Evidence

- [permit](https://etherscan.io/address/0xc68ffbf358d6ba32ac86c7be6cd037fbd15d0d46#code) recovers the signer with ecrecover and requires it to equal the owner; approve takes no signature.
- The [vault](https://etherscan.io/address/0x138eae4dc1759a3bca7549e17fa6da7566ab7dcc) itself holds all 1 gwei of its share supply, the security deposit minted at creation.

## Reviewer notes

### Mechanism

The proxy (ERC-1967) runs EthErc20Vault, StakeWise V3, version 3. Its share token's permit (ERC20Upgradeable, lines 84-119) recovers the signer with ecrecover over the EIP-712 permit hash and reverts unless the recovered address equals the owner named in the call, then sets that owner's allowance; there is no ERC-1271 branch. approve (lines 53-60) sets the caller's allowance with no signature, so a holder whose account has real code keeps the same act by a direct call. Under EIP-8151 such a holder's permit signatures recover nothing and revert; an EIP-7702 delegation still recovers. Initialization mints the 1 gwei security deposit to the vault itself (VaultEthStaking lines 143-144). Deposits (VaultEthStaking lines 34-38, VaultEnterExit _deposit lines 124-148) need only a harvested state and room under capacity, so new holders can appear. The second recovery in the code, registerValidators, accepts the validators manager as caller or through OpenZeppelin SignatureChecker, which falls back to ERC-1271; it is not this notice.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path in permit: none; the recovered address must equal the owner (ERC20Upgradeable lines 99-113).
- Ruled out: a lost act: approve sets the same allowance by a direct call (ERC20Upgradeable lines 53-60).
- Ruled out: registerValidators: the validators manager may call directly, and SignatureChecker asks a signer with code through ERC-1271 (VaultValidators lines 81-87; SignatureChecker lines 22-26).
- Ruled out: the oracle signatures behind registerValidators are checked by the Keeper contract, not here; they are that contract's own finding.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards the available gas, no fixed gas amount; the dossier lists no replays and no recoveries in its trace window.
- Ruled out: an unused implementation: this is the proxy; it is initialized (admin set) and accepts deposits. The 3 other addresses with this code are not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
