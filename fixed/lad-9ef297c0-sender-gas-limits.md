---
id: lad-9ef297c0-sender-gas-limits
format: 2
title: 'LAD: a holder''s stake sent with a tight gas limit fails under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the code fixes no gas amount for the recovery, so a new estimate after activation
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  name: LAD
  code: verified
  code_url: https://etherscan.io/address/0x9ef297c039103301c6c2ee8a1fc7742cae5557ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2811680721a20be6b438dcb507de528338549fd0'
value:
  usd: 6164
  whose: operator
  basis: held
activity:
  txs_90d: 179
impact: liveness
action: Tell holders to let their wallets re-estimate stake and mint gas limits after EIP-8151 activates; no replay
  yet measures the extra gas.
evidence_level: executed
checks:
- id: stake
  source: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  file: contracts/LAD.sol
  line: 79
  has: _verifySign(StakeData(_flag, msg.sender, _id, _expireAt), signature);
  says: stake checks a signature over the holder's stake request
  for:
  - evidence-1
  - what
- id: verify
  source: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  file: contracts/LAD.sol
  line: 163
  has: require(_signer == ECDSA.recover(_hashTypedDataV4(_encodeStakeData(data)), signature), "Invalid signer");
  says: the recovered address must be the stored signer
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls ecrecover
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  has: 60019060a0016020604051602081039080840390855afa15801561261e573d6000803e3d6000fd
  says: the recovery is a STATICCALL to address 1 given GAS; a failed call reverts
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  fn: getSigner()(address)
  is: '0x1d47fdce93661c67ed3973ce65311b4146e43930'
  says: the stored signer is 0x1d47fdce...3930
  for:
  - what
- id: signer-code
  code: '0x1d47fdce93661c67ed3973ce65311b4146e43930'
  is: delegation
  says: the signer holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: paused
  call: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: holder
  call: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  fn: ownerOf(uint256)(address)
  args:
  - 2639
  is: '0x0466747175bb447f7e931472b221a8cc61fcbe97'
  says: 0x0466...be97 holds token 2639, the one it staked
  for:
  - what
- id: flag
  call: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  fn: stakeFlag(uint256)(bool)
  args:
  - 2639
  is: true
  says: token 2639 is staked at the block
  for:
  - notes
- id: withdraw
  source: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  file: contracts/LAD.sol
  lines:
  - 224
  - 225
  has: payable(msg.sender).transfer(address(this).balance);
  says: only the owner withdraws the ETH held here
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  is: '3416000000000000000'
  says: this address holds 3.416 ETH
  for:
  - whose
- id: tx
  tx: '0xe23e1eecc2b91b24982fc487fec4238c8e86b6453b801d002c8c56cf0c82a940'
  to: '0x9ef297c039103301c6c2ee8a1fc7742cae5557ee'
  ok: true
  says: the tight stake was sent to this address and succeeded
  for:
  - action
  - evidence-2
  - what
- id: r-today
  replay: '0xe23e1eecc2b91b24982fc487fec4238c8e86b6453b801d002c8c56cf0c82a940'
  run: today
  ok: true
  says: replayed today the stake passes as sent
  for:
  - evidence-2
  - what
- id: r-8151
  replay: '0xe23e1eecc2b91b24982fc487fec4238c8e86b6453b801d002c8c56cf0c82a940'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it runs out of gas at its 61,243 limit
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9ef297c0, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''recovered with ecrecover given all remaining gas'' is false: the STATICCALL passes
    GAS, and the call receives all but 1/64 of the remaining gas. Say: ''recovered with ecrecover, whose call gets
    all but 1/64 of the remaining gas, not a fixed amount.''; evidence-1: ''the code gives that call all remaining
    gas'' -> ''the code gives that call all but 1/64 of the remaining gas, not a fixed amount.''; justification:
    ''the code gives the recovery all remaining gas'' -> ''the code gives the recovery all  (the card was edited
    after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: LAD: stake and mint recover the stored signer (cold in tx 0xe23e...a940, +3,100) with OpenZeppelin
    ecrecover and no fixed gas; that stake by a 7702 holder had a limit 823 above the least that passes (author''s
    and refuter''s bisects) and runs out of gas in the EIP-8151 replay. Still mintable (146 left), not paused. 3.416
    ETH of mint proceeds (operator). LOW PQ-18, liveness, candidate (no more-gas run). Refuter objected only to
    ''all remaining gas'' wording, already fixed by the reader before the answer; settled on the corrected text.'
related: []
---

## What happens

LAD stakes or unstakes a holder's NFT only with its stored signer's signature, recovered with ecrecover given all but 1/64 of the remaining gas. Under EIP-8151 a real stake that holder 0x0466…be97 sent with a tight gas limit runs out of gas at that limit.

## Evidence

- [stake](https://etherscan.io/address/0x9ef297c039103301c6c2ee8a1fc7742cae5557ee#code) needs the stored signer's signature, recovered with ecrecover; the code gives that call all but 1/64 of the remaining gas.
- [A real stake](https://etherscan.io/tx/0xe23e1eecc2b91b24982fc487fec4238c8e86b6453b801d002c8c56cf0c82a940) passes as sent and runs out of gas replayed under EIP-8151.

## Reviewer notes

### Mechanism

stake(bool,uint256,uint256,bytes) (selector 0x73b11e4d, LAD.sol lines 69-81) requires the caller to own the token, then _verifySign (line 163) requires the stored _signer to equal OpenZeppelin ECDSA.recover of the EIP-712 hash; recover calls Solidity's ecrecover (ECDSA.sol line 139), which the runtime makes a STATICCALL to address 1 with GAS, reverting if the call fails. mint (lines 97-109) checks the same signer the same way. Transaction 0xe23e...a940 (block 26,419,927) is holder 0x0466747175bb447f7e931472b221a8cc61fcbe97 (an account with an EIP-7702 delegation, nonce 216 at the block) staking token 2639 with limit 61,243 and gasUsed 60,420; it calls no other contract and emits no log. Not re-runnable here: eth_call at block 26,419,926 from the holder with the same calldata and no value passes at 60,420 and fails at 60,419 (the gateway gave no answer, which it gives for a revert), so the limit is 823 above the least that passes, below the 3,100 a cold recovery adds. The dossier's replay passes today and runs out of gas under EIP-8151 alone at 61,243; no more-gas run exists. The signer at the block is 0x1d47fdce...3930, an account with an EIP-7702 delegation, which still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL given GAS (all but 1/64 of what is left), so the fault is the sender's limit.
- Ruled out: a bundled step that checks the same signer: the transaction is a direct call to stake on this address and calls no other contract.
- Ruled out: a paused or closed path: paused() is false at the block and the holder still owns token 2639 with its stake flag set.
- Ruled out: the stored signer's migration notice is the separate card lad-9ef297c0-rotate-signer-before-migrating, not folded here.
- Ruled out: the old card's claim that the transaction passes with more gas: no more-gas run is in the dossier, so the card does not say it.

### Questions

- Replay 0xe23e1eecc2b91b24982fc487fec4238c8e86b6453b801d002c8c56cf0c82a940 with run eip8151_more_gas: the dossier has no more-gas run, so the gas this stake needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
