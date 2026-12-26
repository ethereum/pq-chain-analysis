---
id: staking-8a4b4c2a-signer-quorum
format: 2
title: "Celer staking slashes delegators on its validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys slash staked CELR; delegators can leave, and the owner can move the stake while it is paused."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a4b4c2acadeaa7206df96f00052e41d74a015ce#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf380166f8490f24af32bf47d1aa217fba62b6575"
value:
  usd: 64
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a staking contract that checks post-quantum signatures, pause this one and move the stake with drainToken."
evidence_level: source
checks:
- id: "recover"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  line: 451
  has: "address signer = hash.recover(_sigs[i]);"
  says: "each signature is recovered with ECDSA, with no ERC-1271 step"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "map"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  line: 454
  has: "dt.Validator storage validator = validators[signerVals[signer]];"
  says: "the recovered address is looked up in signerVals, which maps a signer to its validator"
  for:
  - notes
- id: "bonded-only"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  lines: [455, 456]
  has: "if (validator.status != dt.ValidatorStatus.Bonded) {"
  says: "only a bonded validator's tokens count toward the quorum"
  for:
  - evidence-1
- id: "quorum-sum"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  lines: [458, 461]
  has: "if (signedTokens >= quorum) {"
  says: "the signatures that check must add up to the quorum before the call returns true"
  for:
  - what
  - evidence-1
- id: "quorum-calc"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  lines: [484, 486]
  has: "return (bondedTokens * 2) / 3 + 1;"
  says: "the quorum is two thirds of the bonded tokens plus one"
  for:
  - what
  - evidence-1
  - justification
- id: "slash"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  lines: [327, 329]
  has: "verifySignatures(abi.encodePacked(domain, _slashRequest), _sigs);"
  says: "every slash checks the validator signatures over the request before it changes anything"
  for:
  - what
  - evidence-2
  - justification
- id: "update"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  lines: [128, 142]
  has: "function updateValidatorSigner(address _signer) external {"
  says: "a validator replaces its signer with an external call that no owner, timelock or pause gates"
  for:
  - notes
- id: "celr"
  call: "0x4f9254c83eb525f9fcf346490bbb3ed28a81c667"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"]
  is: 1814605668243034780670139869
  says: "the contract holds the staked CELR of its delegators"
  for:
  - what
  - evidence-3
  - whose
- id: "delegate"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  line: 225
  has: "CELER_TOKEN.safeTransferFrom(delAddr, address(this), _tokens);"
  says: "a delegation transfers the delegator's own tokens into the contract"
  for:
  - what
  - whose
- id: "undelegate-pay"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  line: 288
  has: "CELER_TOKEN.safeTransfer(delAddr, tokens);"
  says: "an undelegation pays the tokens back to the delegator"
  for:
  - justification
  - whose
- id: "drain"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  lines: [432, 433]
  has: "function drainToken(uint256 _amount) external whenPaused onlyOwner {"
  says: "the owner can take the CELR out while the contract is paused"
  for: [justification, action, notes]
- id: "paused"
  call: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused"
  for:
  - notes
- id: "bonded-num"
  call: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  fn: "getBondedValidatorNum()(uint256)"
  is: 12
  says: "twelve validators are bonded"
  for:
  - notes
- id: "reward"
  source: "0xb01fd7bc0b3c433e313bf92dac09ff3942212b42"
  file: "contracts/StakingReward.sol"
  lines: [33, 34]
  has: "staking.verifySignatures(abi.encodePacked(domain, _rewardRequest), _sigs);"
  says: "the reward contract gates every claim on this contract's signature check"
  for:
  - evidence-2
- id: "tx"
  tx: "0xb498b602aa1802631ab68d4ae53337e9692600fa503abfa6d0863159e8e94d76"
  to: "0xb01fd7bc0b3c433e313bf92dac09ff3942212b42"
  ok: true
  says: "the claim that carried those signatures succeeded"
  for:
  - notes
- id: "max-slash-line"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/Staking.sol"
  line: 334
  has: "require(request.slashFactor <= params[dt.ParamName.MaxSlashFactor], \"Exceed max slash factor\");"
  says: "a slash may take no more than the MaxSlashFactor parameter"
  for:
  - what
  - notes
- id: "max-slash"
  call: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  fn: "params(uint8)(uint256)"
  args: [8]
  is: 1
  says: "MaxSlashFactor is 1 at the block"
  for:
  - what
  - notes
- id: "slash-decimal"
  source: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  file: "contracts/libraries/DataTypes.sol"
  line: 10
  has: "uint256 constant SLASH_FACTOR_DECIMAL = 1e6;"
  says: "slash factors are in millionths"
  for:
  - what
  - notes
- id: "unbonding"
  call: "0x8a4b4c2acadeaa7206df96f00052e41d74a015ce"
  fn: "params(uint8)(uint256)"
  args: [2]
  is: 45000
  says: "the unbonding period is 45,000 blocks"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures ECDSA-recovers validators up to 2/3 of bonded stake (Staking.sol:451-461); slash pays collectors, bounded by MaxSlashFactor 1e-6; not paused; immutable"
  claims: "9d9e8c05ff91c6eae673f47e17ce5adfafc1ef95a235ed0a5ef082e04cb60150"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slash (Staking.sol 327-386) needs ECDSA quorum, caps slashFactor at MaxSlashFactor=1 (1e-6) and pays the request's collectors; 1.8B CELR held, drainToken whenPaused."
  claims: "70cda6dca9e725af9455c5594f3b4f1f3facf0476e24248182beb6ec3d78eae0"
related:
- staking-8a4b4c2a-rotate-signer-before-migrating
---

## What happens

This contract holds CELR that delegators staked. It slashes a validator on a request that validators with two thirds of the bonded stake sign with ECDSA. A quantum attacker who derives their keys can slash delegators, at most a millionth of a validator's stake a request, and take the slashed CELR.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x8a4b4c2acadeaa7206df96f00052e41d74a015ce#code) recovers each signer with ECDSA and adds up the bonded stake until two thirds have signed.
- Slashes and the [reward contract](https://etherscan.io/address/0xb01fd7bc0b3c433e313bf92dac09ff3942212b42#code) rest on that check alone.
- It holds [1.8 billion CELR](https://etherscan.io/address/0x8a4b4c2acadeaa7206df96f00052e41d74a015ce) of delegators' stake.

## Reviewer notes

### Mechanism

slash (Staking.sol 327) checks verifySignatures over the request, which names the validator, the share to slash and the collectors that receive it. claimReward in 0xb01fd7bc uses the same check. updateValidatorSigner lets a validator set another ECDSA signer. The contract isn't a proxy; delegators can undelegate after the unbonding period. The owner's drainToken (432) sends any amount of CELR to the owner while the contract is paused. Rated MEDIUM (exposure rubric, steps 2 and 3): the owner moves the stake to a new contract, or delegators leave.

### Checks

- eth_getCode at block 26,700,000: 24,099 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xf380166f8490f24af32bf47d1aa217fba62b6575
- Sourcify for 0x8a4b4c2acadeaa7206df96f00052e41d74a015ce: verified, name Staking
- value at block 26,700,000: 0.04 ETH + 0 priced tokens = $64
- Ruled out: a pause in force: paused() is false.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on slash at the block: not paused, an unused nonce, an unexpired request, a bonded or unbonding validator, and MaxSlashFactor 1 of 1,000,000, so each request takes at most a millionth of the validator's tokens and a large take needs many requests. MaxSlashFactor is a parameter, so it can change. Delegators can leave after 45,000 blocks of unbonding.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: the MaxSlashFactor bound added to the card; MEDIUM kept (step 3: a new staking contract that delegators move to).
- 2026-12-26: the owner's drainToken and the delegators' exit named as the fix; MEDIUM kept (#5330, R1 step 2).
