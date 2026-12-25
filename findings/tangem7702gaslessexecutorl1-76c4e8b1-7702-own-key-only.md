---
id: tangem7702gaslessexecutorl1-76c4e8b1-7702-own-key-only
format: 2
title: Account's funds lock if it takes Tangem's gasless logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76c4e8b1e5be4b2597823c227f48b8fe9324441c'
  name: Tangem7702GaslessExecutorL1
  project: tangem
  code: verified
  code_url: https://etherscan.io/address/0xb94b392b61c16ddb7118849d4970570c07f75dd1#code
  copies: 12656
  family: '0xeb57a1f4f4c372087c4059055e6e27ef6c0cabc8e57b1c0687cf8de993cb0791'
value:
  usd: 2549511
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Tell Tangem account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0x76c4e8b1e5be4b2597823c227f48b8fe9324441c'
  is: delegation
  target: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  says: the account's code is an EIP-7702 delegation to the verified Tangem7702GaslessExecutorL1 logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x76c4e8b1e5be4b2597823c227f48b8fe9324441c'
  is: 1
  says: the account is an EOA in use (nonce 1)
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x76c4e8b1e5be4b2597823c227f48b8fe9324441c'
  is: '1412815895626215605966'
  says: the account holds 1,412.8 ETH
  for:
  - evidence-3
- id: domain
  call: '0x76c4e8b1e5be4b2597823c227f48b8fe9324441c'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Tangem7702GaslessExecutor
  - '1'
  - '1'
  - '0x76c4e8b1e5be4b2597823c227f48b8fe9324441c'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the account's logic signs under Tangem's EIP-712 domain, bound to this account's address
  for:
  - action
  - what
- id: ctrnonce
  call: '0x76c4e8b1e5be4b2597823c227f48b8fe9324441c'
  fn: nonce()(uint256)
  is: '1'
  says: the account has run 1 signed gasless transaction(s) through this logic
  for:
  - evidence-3
- id: usetx
  tx: '0x608155bc2fd7b2eb1f9eff445089655232f4cddf47e0fa1ef07c4c5806579659'
  to: '0xf67e35af6a18a01702e6c2f1e18a63c2fc3a528c'
  ok: true
  says: a relayer ran a signed transaction of this account through Tangem's entry point
  for:
  - evidence-3
- id: own1
  source: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  file: contracts/executor/Tangem7702GaslessExecutor.sol
  lines:
  - 287
  - 289
  has: address signer = ECDSA.recover(digest, signature); require(signer == address(this), InvalidSigner(signer,
    address(this)));
  says: a single signed transaction runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: own2
  source: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  file: contracts/executor/Tangem7702GaslessExecutor.sol
  lines:
  - 310
  - 312
  has: address signer = ECDSA.recover(digest, signature); require(signer == address(this), InvalidSigner(signer,
    address(this)));
  says: a signed batch runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - what
- id: exec1
  source: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  file: contracts/executor/Tangem7702GaslessExecutor.sol
  lines:
  - 88
  - 96
  has: _verifyGaslessTransaction(gaslessTx, signature);
  says: executeTransaction checks the signature before making the call
  for:
  - evidence-1
  - what
- id: exec2
  source: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  file: contracts/executor/Tangem7702GaslessExecutor.sol
  line: 163
  has: _verifyGaslessBatchTransaction(gaslessTx, signature);
  says: executeBatchTransaction checks the signature before making the calls
  for:
  - evidence-1
  - what
- id: statevar
  source: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  file: contracts/executor/Tangem7702GaslessExecutor.sol
  line: 60
  has: uint256 public nonce;
  says: the logic's only stored value is the replay nonce; it keeps no owner or other key
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 reply
  for:
  - evidence-2
  - what
- id: exsel
  selector: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  fn: executeTransaction(((address,uint256,uint256,bytes),(address,uint256,uint256,uint256,uint256,address),uint256),bytes,bool)
  says: the logic exposes the signed executeTransaction
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: l1name
  source: '0xb94b392b61c16ddb7118849d4970570c07f75dd1'
  file: contracts/executor/Tangem7702GaslessExecutorL1.sol
  line: 9
  has: contract Tangem7702GaslessExecutorL1 is
  says: the verified logic the account delegates to is Tangem7702GaslessExecutorL1
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-76c4e8b1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (1,412.8 ETH) delegated by EIP-7702 to Tangem''s verified Tangem7702GaslessExecutorL1
    build 0xb94b...5dd1. Its signed single and batch execution run only when the recovery equals the account''s
    own address (lines 287-289, 310-312); the logic keeps no stored key, owner, relayer role or ERC-1271 reply,
    and receive/fallback do nothing. Re-rated LOW -> INFORMATIONAL PQ-20 migration notice (breaks only if the account
    takes this logic as real code; the delegation keeps working), impact funds-locked (no signed exit and EIP-3607
    stops sending). The family''s eip8151_self_real_code replay is not cited: the entry point''s own delegation
    check would also fail with real code, so it does not isolate the signature check. Action: keep the delegation
    or move to logic with another key before taking real code. Refuter agreed with no objection; reader read the
    sheet, no correction.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (12,658 to 12,656) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "a705c43ab1c7c3700dfa137ef8ffe8a0dc6499f8a9f4a47053b8384ed879207b"
related: []
---

## What happens

This account runs Tangem's gasless executor through an EIP-7702 delegation, which keeps working. Its signed transactions and batches run only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xb94b392b61c16ddb7118849d4970570c07f75dd1#code) runs a signed transaction or batch only when ECDSA recovers the account's own address.
- The [same logic](https://etherscan.io/address/0xb94b392b61c16ddb7118849d4970570c07f75dd1#code) stores no other key and has no ERC-1271 reply, so nothing else can sign for the account.
- The [account](https://etherscan.io/address/0x76c4e8b1e5be4b2597823c227f48b8fe9324441c) delegates to this logic, holds 1,412.8 ETH and has run a [signed transaction](https://etherscan.io/tx/0x608155bc2fd7b2eb1f9eff445089655232f4cddf47e0fa1ef07c4c5806579659) through it.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xb94b392b61c16ddb7118849d4970570c07f75dd1 (Tangem7702GaslessExecutorL1, verified, not upgradeable). The logic exposes eight functions: executeTransaction, executeBatchTransaction, nonce, eip712Domain, supportsInterface and the ERC-721/ERC-1155 receiver hooks; receive and fallback accept ETH and do nothing. executeTransaction (lines 75-125) and executeBatchTransaction (133-196) are open to any caller and call _verifyGaslessTransaction / _verifyGaslessBatchTransaction (282-293, 300-316), which check the stored nonce, build the EIP-712 digest (domain bound to address(this)) and require ECDSA.recover(digest, signature) == address(this) (lines 289 and 312). Only then do they make the signed calls and pay the relayer's fee in the signed token. There is no stored owner (the only state is nonce, line 60), no ERC-1271 isValidSignature and no function the account calls on itself. Under EIP-8151 the delegated account still recovers, and its key also sends ordinary transactions. If the account held this logic as real code, ECDSA.recover would get nothing for its own key and revert, Tangem's entry point would also refuse it (it requires a delegation to this logic), and EIP-3607 stops it sending: what it holds is locked. Value: 1,412.8 ETH at this address alone.

### Checks

- Header facts: this address alone, at block 26,438,999; 12,656 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the logic has no isValidSignature selector, and both checks compare only with address(this) (lines 289, 312); the only stored value is nonce.
- Ruled out: a direct path: no execute function the account can call on itself exists; today, as a delegated EOA, the holder's key also sends ordinary transactions, which real code would stop (EIP-3607).
- Ruled out: breaks-by-itself: family replay 0xda90...3d68 (another account of this code, USDC approve through the entry point) succeeds under EIP-8151 alone (+200 gas). The signed maxTokenFee cap could only bite on a fee already within a few hundred gas of it; no gas amount is fixed for the recovery.
- Ruled out: replay evidence: the same replay reverts under eip8151_self_real_code, but Tangem's entry point first requires the account's code to be a delegation to this logic (fetchDelegate), which real code fails, so the revert does not isolate the signature check; not cited.
- Ruled out: unused-implementation: this address is a live account, not the logic; the other accounts running this code are their own rows.
- Ruled out: key-state: the account's code is a delegation, not real code, so its key signs here today (one gasless transaction at block 26,392,462, whose authorization also set the delegation).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 12,658 -> 12,656, every account on the delegate at block 26,438,999 (#3670).
