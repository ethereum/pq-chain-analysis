---
id: pinecore-d412054c-revealed-secret-blocked
format: 2
title: Anyone can block a Pine limit order by giving its public witness key real code
status: confirmed
severity: MEDIUM
justification: A blocked order never fills and the contract cannot be changed; its owner still gets the funds back
  by cancelling.
category: voided-by-migration
pattern: PQ-35
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  name: PineCore
  project: pine-finance
  code: verified
  code_url: https://etherscan.io/address/0xd412054cca18a61278ced6f674a526a6940ebd84#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4387
  whose: users
  basis: held
activity: {}
impact: liveness
action: Stop sending new orders here before EIP-8151 activates; owners of blocked orders take their funds back with
  cancelOrder.
evidence_level: source
checks:
- id: recover
  source: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  file: PineCore.sol
  lines:
  - 840
  - 843
  has: address witness = ECDSA.recover( keccak256(abi.encodePacked(msg.sender)), _signature );
  says: executeOrder recovers the witness from a signature over the caller's address
  for:
  - evidence-1
  - justification
  - what
- id: key
  source: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  file: PineCore.sol
  lines:
  - 845
  - 854
  has: uint256 amount = _pullOrder(_inputToken, key, address(_module));
  says: the recovered witness goes into the order key, and the funds under that key are pulled to the module
  for:
  - evidence-1
  - justification
  - what
- id: no-amount
  source: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  file: PineCore.sol
  line: 855
  has: 'require(amount > 0, "PineCore#executeOrder: INVALID_ORDER");'
  says: an order key with nothing under it reverts
  for:
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  file: PineCore.sol
  lines:
  - 653
  - 669
  has: 'require(msg.sender == _owner, "PineCore#cancelOrder: INVALID_OWNER");'
  says: the order's owner cancels by a direct call and pulls the order's funds to itself, with no signature
  for:
  - action
  - justification
- id: pull
  source: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  file: PineCore.sol
  lines:
  - 966
  - 973
  has: '(bool success,) = _to.call{value: amount}("");'
  says: an ETH order is paid out with a call that forwards all gas; a token order through its vault
  for:
  - action
- id: deposit
  source: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  file: PineCore.sol
  lines:
  - 617
  - 642
  has: ethDeposits[key] = ethDeposits[key].add(msg.value);
  says: ETH held here is credited to the order of the user who deposited it
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd412054cca18a61278ced6f674a526a6940ebd84'
  is: '2431287751000000001'
  says: the contract holds about 2.43 ETH
  for:
  - whose
- id: deposit-tx
  tx: '0xaa3c05f13f8f00b5e5e74d723488453f71b0794477aa5abf81fb0c573a00bc9c'
  to: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  ok: true
  says: a user placed an ETH order here
  for:
  - evidence-2
- id: deposit-log
  logs: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  topic: '0x294738b98bcebacf616fd72532d3d8d8d229807bf03b68b25681bfbbdb3d3fe5'
  from: 10766183
  to: 10768182
  has: 00000000000000000000000048beeccea9337d685f18ffad817faf7086fcf92100000000000000000000000000000000000000000000000000000000000000c02070696e652e66696e616e63652020d83ddc09362cbf9570a9bc39e15f21c91a
  says: the deposit's DepositETH log carries the order's witness 0x48beecce and, as the secret, the scalar 0x2070...c91a
  for:
  - evidence-2
  - what
- id: witness-key
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179817319010bf828b3ee9fc65d64ccb326cc7bb38c4257cc363a7e4e68f6393f380'
  is: '0x00000000000000000000000048beeccea9337d685f18ffad817faf7086fcf921'
  says: 'the published secret times G is the witness address: the secret is the witness''s private key'
  for:
  - evidence-2
  - what
- id: team
  source: '0xd412054cca18a61278ced6f674a526a6940ebd84'
  file: PineCore.sol
  lines:
  - 7
  - 8
  has: Original work by Pine.Finance
  says: the verified source names Pine.Finance as its authors
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d412054c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: PineCore limit orders: executeOrder accepts an order only when ECDSA recovers the order''s witness,
    a throwaway key whose private key (the order''s secret) is published on chain at deposit; anyone who reads it
    can give the witness address real code, and that order then never fills. Moved to revealed-secret-blocked (PQ-35),
    MEDIUM, impact liveness: no upgrade and no admin, while the owner''s cancelOrder returns the funds without a
    signature. Refuter agreed (recomputed secret x G = witness 0x48beecce, no code at the block); no correction
    by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOrder keys funds on the witness recovered from a signature (lines 840-855), the deposit log publishes the witness's private key (witness-key call), and cancelOrder (653-669) returns funds to the owner"
  claims: "c2117ed2e9d7918dbaabaca9f78179594251fd8ee39dfb21183470695a030035"
related: []
---

## What happens

Pine fills a limit order when a relayer signs its own address with the order's witness key, whose private key the order publishes at deposit. Anyone who reads that key can give the witness address real code; the signature then recovers nothing and the order cannot be filled.

## Evidence

- [executeOrder](https://etherscan.io/address/0xd412054cca18a61278ced6f674a526a6940ebd84#code) recovers the witness from a signature over the caller and folds it into the order key that holds the funds.
- [A deposit](https://etherscan.io/tx/0xaa3c05f13f8f00b5e5e74d723488453f71b0794477aa5abf81fb0c573a00bc9c) publishes the witness key in its order data; that key is the private key of the order's witness address.

## Reviewer notes

### Mechanism

executeOrder (lines 831-875) is open to anyone. It recovers witness = ECDSA.recover(keccak256(msg.sender), _signature) (line 840), computes key = keyOf(module, inputToken, owner, witness, data) (lines 845-851) and pulls the order's ETH deposit or token vault for that key to the module (line 854), reverting INVALID_ORDER when the amount is 0 (line 855). The witness is a throwaway key: the order data that depositEth decodes and logs in DepositETH (lines 617-642) carries it as the sixth field, the secret, which the source documents as the witness's private key (lines 734, 763) so that any relayer can sign its own address and fill the order without being front-run. A real deposit (block 10,766,226, tx 0xaa3c05f1) logs secret 0x2070...c91a; ecrecover used as curve arithmetic on that scalar returns the order's witness 0x48beecce. Under EIP-8151 ecrecover returns nothing for an address with rejected code, and whoever holds the key can give its address such code (an ECDSA-disabled delegation under EIP-7851, or code under SETCODEFROM). Then every recovery for that order fails, key differs, amount is 0 and executeOrder reverts, for good. The amended text does not help: only the witness's own code can vouch, and whoever set that code did not want the order filled. cancelOrder (lines 653-679) needs only msg.sender == owner and pulls the same deposit back to the owner with a full-gas call (line 969), so nothing is locked. The contract has no admin and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17 (the row's old issue): the witness is not a trusted signer anyone rotates; it is a per-order key published on chain at deposit, so whoever reads it, not only its holder, can void it.
- Ruled out: funds locked: cancelOrder needs no signature (line 660) and returns ETH with a full-gas call (line 969) or tokens through the vault (line 972).
- Ruled out: a fault usable today: without EIP-8151 a witness address with code still recovers, so the order fills as designed.
- Ruled out: the two deposits read in blocks 10,766,183 to 10,768,182 are settled (ethDeposits is 0 for both keys at the block); the card does not claim which orders are open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
