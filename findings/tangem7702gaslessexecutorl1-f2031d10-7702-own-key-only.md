---
id: tangem7702gaslessexecutorl1-f2031d10-7702-own-key-only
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
  address: '0xf2031d100ee36e25d0f3ab7550f2acbf57dfcd4f'
  name: Tangem7702GaslessExecutorL1
  project: tangem
  code: verified
  code_url: https://etherscan.io/address/0xe3014e9ab2739adef234b3829c79128746160178#code
  copies: 15149
  family: '0x903dfacce56cdd1296fef0de28d2c7bb1b9c0b43128939af68b207a3ad02c7db'
value:
  usd: 429485
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: funds-locked
action: Tell Tangem account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xf2031d100ee36e25d0f3ab7550f2acbf57dfcd4f'
  is: delegation
  target: '0xe3014e9ab2739adef234b3829c79128746160178'
  says: the account's code is an EIP-7702 delegation to the verified Tangem7702GaslessExecutorL1 logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xf2031d100ee36e25d0f3ab7550f2acbf57dfcd4f'
  is: 263
  says: the account is an EOA in use (nonce 263)
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf2031d100ee36e25d0f3ab7550f2acbf57dfcd4f'
  is: '237999934746793046244'
  says: the account holds 238.0 ETH
  for:
  - evidence-3
- id: domain
  call: '0xf2031d100ee36e25d0f3ab7550f2acbf57dfcd4f'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Tangem7702GaslessExecutor
  - '1'
  - '1'
  - '0xf2031d100ee36e25d0f3ab7550f2acbf57dfcd4f'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the account's logic signs under Tangem's EIP-712 domain, bound to this account's address
  for:
  - action
  - what
- id: ctrnonce
  call: '0xf2031d100ee36e25d0f3ab7550f2acbf57dfcd4f'
  fn: nonce()(uint256)
  is: '10'
  says: the account has run 10 signed gasless transactions through this logic
  for:
  - evidence-3
- id: usetx
  tx: '0x0304c0f745e2c42576744cd9ababad7baa550f8de78e0663e5021670c5d9898f'
  to: '0x9a74442ad2d0c8c2ca035a6f9b6122a085e72f0f'
  ok: true
  says: a relayer ran a signed transaction of this account through a Tangem forwarder at block 25,885,580
  for:
  - evidence-3
- id: own
  source: '0xe3014e9ab2739adef234b3829c79128746160178'
  file: contracts/executor/Tangem7702GaslessExecutor.sol
  lines:
  - 169
  - 171
  has: address signer = ECDSA.recover(digest, signature); require(signer == address(this), InvalidSigner(signer,
    address(this)));
  says: a signed transaction runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: exec
  source: '0xe3014e9ab2739adef234b3829c79128746160178'
  file: contracts/executor/Tangem7702GaslessExecutor.sol
  lines:
  - 62
  - 66
  has: _verifyGaslessTransaction(gaslessTx, signature);
  says: executeTransaction checks the signature before making the call
  for:
  - evidence-1
  - what
- id: statevar
  source: '0xe3014e9ab2739adef234b3829c79128746160178'
  file: contracts/executor/Tangem7702GaslessExecutor.sol
  line: 38
  has: uint256 public nonce;
  says: the logic's only stored value is the replay nonce; it keeps no owner or other key
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0xe3014e9ab2739adef234b3829c79128746160178'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 reply
  for:
  - evidence-2
  - what
- id: exsel
  selector: '0xe3014e9ab2739adef234b3829c79128746160178'
  fn: executeTransaction(((address,uint256,bytes),(address,uint256,uint256,uint256,uint256,address),uint256),bytes,bool)
  says: the logic exposes the signed executeTransaction
  for:
  - evidence-1
- id: nobatch
  selector: '0xe3014e9ab2739adef234b3829c79128746160178'
  fn: executeBatchTransaction(((address,uint256,uint256,bytes)[],(address,uint256,uint256,uint256,uint256,address),uint256),bytes,bool)
  absent: true
  says: this build has no batch function
  for:
  - notes
- id: l1name
  source: '0xe3014e9ab2739adef234b3829c79128746160178'
  file: contracts/executor/Tangem7702GaslessExecutorL1.sol
  line: 9
  has: contract Tangem7702GaslessExecutorL1 is
  says: the verified logic the account delegates to is Tangem7702GaslessExecutorL1
  for:
  - name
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f2031d10, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 263, 238.0 ETH) delegated by EIP-7702 to Tangem''s verified Tangem7702GaslessExecutorL1
    build 0xe301...0178 (single executeTransaction, no batch). executeTransaction is open to any caller but runs
    only when _verifyGaslessTransaction (lines 164-176) recovers the account''s own address (line 171); the logic
    stores only a nonce, has no ERC-1271 reply and no owner or relayer role; receive/fallback do nothing. Re-rated
    LOW -> INFORMATIONAL PQ-20 migration notice (breaks only if the account takes this logic as real code; the delegation
    keeps working), impact funds-locked (no signed exit and EIP-3607 stops sending). Action: keep the delegation
    or move to logic with another key before taking real code. Refuter agreed with no objection; reader read the
    sheet, no correction.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (15,150 to 15,149) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "4270c50853983e8349569d878c665ed2bbca44be9797cb81f6c1e8d696b70d64"
related: []
---

## What happens

This account runs Tangem's gasless executor through an EIP-7702 delegation, which keeps working. Its signed transactions run only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xe3014e9ab2739adef234b3829c79128746160178#code) runs a signed transaction only when ECDSA recovers the account's own address.
- The [same logic](https://etherscan.io/address/0xe3014e9ab2739adef234b3829c79128746160178#code) stores no other key and has no ERC-1271 reply, so nothing else can sign for the account.
- The [account](https://etherscan.io/address/0xf2031d100ee36e25d0f3ab7550f2acbf57dfcd4f) delegates to this logic, holds 238.0 ETH and has run [signed transactions](https://etherscan.io/tx/0x0304c0f745e2c42576744cd9ababad7baa550f8de78e0663e5021670c5d9898f) through it.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 263) whose code is the EIP-7702 indicator to 0xe3014e9ab2739adef234b3829c79128746160178 (Tangem7702GaslessExecutorL1, verified, not upgradeable), a build that differs from 0xb94b...5dd1: it has a single executeTransaction and no batch function. The logic exposes seven functions: executeTransaction, nonce, eip712Domain, supportsInterface and the ERC-721/ERC-1155 receiver hooks; receive and fallback accept ETH and do nothing. executeTransaction (lines 53-100) is open to any caller and calls _verifyGaslessTransaction (164-176), which checks the stored nonce, builds the EIP-712 digest (domain bound to address(this)) and requires ECDSA.recover(digest, signature) == address(this) (line 171). Only then does it make the signed call, forwarding all gas but the fee reserve, and pay the relayer's fee in the signed token. There is no stored owner (the only state is nonce, line 38), no ERC-1271 isValidSignature and no function the account calls on itself. Under EIP-8151 the delegated account still recovers, and its key also sends ordinary transactions. If the account held this logic as real code, ECDSA.recover would get nothing for its own key and revert, and EIP-3607 stops it sending: what it holds (238.0 ETH at this address alone) is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 15,149 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the logic has no isValidSignature selector, and the check compares only with address(this) (line 171); the only stored value is nonce.
- Ruled out: a direct path: no execute function the account can call on itself exists; today, as a delegated EOA, the holder's key also sends ordinary transactions (nonce 263), which real code would stop (EIP-3607).
- Ruled out: breaks-by-itself: family replay 0x0eed...416f (another account of this code) succeeds under EIP-8151 alone (+200 gas); the call forwards all gas but a fixed reserve, so no gas amount is fixed for the recovery. The signed maxTokenFee cap could only bite on a fee already within a few hundred gas of it. No real-code replay exists for this code.
- Ruled out: unused-implementation: this address is a live account, not the logic; its last signed transaction is 0x0304...898f (block 25,885,580, through forwarder 0x9a74...2f0f, whose authorization also set this delegation); the two later calls are plain ETH transfers into it (238.0 ETH and 1 gwei).
- Ruled out: related row: 0x76c4...441c runs the newer Tangem7702GaslessExecutorL1 build (0xb94b...5dd1) with the same own-key check; each account is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 15,150 -> 15,149, every account on the delegate at block 26,438,999 (#3670).
