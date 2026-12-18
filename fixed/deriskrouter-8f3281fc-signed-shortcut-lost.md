---
id: deriskrouter-8f3281fc-signed-shortcut-lost
format: 2
title: DeriskRouter users whose accounts take real code lose the signed path
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops, and only for a user whose account takes real code; calling derisk
  directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  name: DeriskRouter
  code: verified
  code_url: https://etherscan.io/address/0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480#code
  copies: 1
  upgradeable: 'no'
  admin: '0x84ba2321d46814fb1aa69a7b71882efea50f700c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call derisk directly from their own account; the signed executor path stops once their account
  takes real code.
evidence_level: source
checks:
- id: entry
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: contracts/DeriskRouter.sol
  line: 61
  has: function derisk(address payable userWallet, address token, uint256 nonce, uint256 signatureDeadline, uint256
    amountIn, uint256 minAmountOut, bytes calldata signature) external
  says: derisk takes the user, token, nonce, deadline, amounts and a signature
  for:
  - what
- id: executor
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: contracts/DeriskRouter.sol
  line: 67
  has: if (!isExecutor[msg.sender]) revert NOT_AUTHORIZED();
  says: only an executor can submit an order for someone else
  for:
  - what
- id: set-executor
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: contracts/DeriskRouter.sol
  lines:
  - 172
  - 175
  has: if (msg.sender != owner) revert NOT_AUTHORIZED(); isExecutor[executor] = value;
  says: the owner sets which addresses are executors
  for:
  - what
- id: recover
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: contracts/DeriskRouter.sol
  line: 70
  has: address recoveredAddress = digest.recover(signature);
  says: the order's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: contracts/DeriskRouter.sol
  line: 71
  has: if (recoveredAddress != userWallet) revert INVALID_SIGNATURE();
  says: the recovered signer must equal the user named in the call
  for:
  - evidence-1
  - what
- id: direct
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: contracts/DeriskRouter.sol
  line: 64
  has: if (msg.sender != userWallet) {
  says: the signature block runs only when someone other than the user calls
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payout
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: contracts/DeriskRouter.sol
  line: 83
  has: userWallet.sendValue(address(this).balance);
  says: the swap proceeds go to the user's address
  for:
  - what
- id: ecdsa
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: empty
  source: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 143
  - 144
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty ecrecover result counts as an invalid signature
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - justification
- id: no-1271-legacy
  bytecode: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - justification
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: valid-order
  call: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  fn: derisk(address,address,uint256,uint256,uint256,uint256,bytes)
  args:
  - '0x4374bC2FB933920Da821Ca05aA8741C1463F781f'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1
  - 99999999999
  - 0
  - 0
  - '0xe4d821e930976dca1fb59d1eb5f408568753ab872088207ea0a4f6c446b0c49a3e4a7f41fdb162cbd27f4d5fcb3932dafff20e15e45f916d74e565426e12a1e91c'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480':
      stateDiff:
        '0x21a04c78c9a47faf25f1fa38c3dd0ed592044502e866847a1de3e9d69e749221': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'UniswapV2Library: INSUFFICIENT_INPUT_AMOUNT'
  says: a valid signature of the user passes the check and reaches the swap (zero input reverts)
  for:
  - evidence-1
  - what
- id: wrong-signer
  call: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  fn: derisk(address,address,uint256,uint256,uint256,uint256,bytes)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 0
  - 0
  - '0x0287eae512c4bf1e9fc29a2939e6ff8bd3d55064cb54a48d1e6217759b4186432a129634f5478a9fbc43565664538033e440be81c52ccb4037673b6024824e791b'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480':
      stateDiff:
        '0x21a04c78c9a47faf25f1fa38c3dd0ed592044502e866847a1de3e9d69e749221': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xa3402a38'
  says: a signature from another key is rejected with INVALID_SIGNATURE
  for:
  - evidence-1
- id: wrong-1271
  call: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  fn: derisk(address,address,uint256,uint256,uint256,uint256,bytes)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 0
  - 0
  - '0x0287eae512c4bf1e9fc29a2939e6ff8bd3d55064cb54a48d1e6217759b4186432a129634f5478a9fbc43565664538033e440be81c52ccb4037673b6024824e791b'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480':
      stateDiff:
        '0x21a04c78c9a47faf25f1fa38c3dd0ed592044502e866847a1de3e9d69e749221': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xa3402a38'
  says: ERC-1271-answering code at the user address does not change the rejection
  for:
  - evidence-3
- id: direct-call
  call: '0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480'
  fn: derisk(address,address,uint256,uint256,uint256,uint256,bytes)
  args:
  - '0x4374bC2FB933920Da821Ca05aA8741C1463F781f'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  - 0
  - 0
  - 0
  - 0x
  from: '0x4374bC2FB933920Da821Ca05aA8741C1463F781f'
  reverts_with: 'UniswapV2Library: INSUFFICIENT_INPUT_AMOUNT'
  says: a call from the user address skips the expired deadline, nonce and signature checks
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8f3281fc, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DeriskRouter: when an executor calls derisk, the order signer is recovered with ECDSA and must
    equal the user (DeriskRouter.sol 70-71); when the user calls directly, the signature block is skipped (64-72).
    No ERC-1271 selector; a valid signed order reaches the swap and a wrong signer reverts INVALID_SIGNATURE. Re-rated
    LOW to INFORMATIONAL (PQ-19): only the signed executor path stops when a user''s account takes real code; direct
    calls remain. Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: DeriskRouter recovers the order signer with ECDSA and requires it to equal the user when an executor calls; a call from the user skips the signature checks; no ERC-1271 selector is present."
  claims: "57e2f6a6f87ef07f68a99953164acc3bd2f866f879e223990e5b7face52611a6"
related: []
---

## What happens

DeriskRouter lets an approved executor swap a user's token for ETH and pay the user on the user's ECDSA-signed order. The user can call derisk directly from its own account without a signature. A user whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480#code) recovers the order's signer with ECDSA and requires it to equal the user named in the call.
- [The same function](https://etherscan.io/address/0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480#code) skips the signature, nonce, deadline and executor checks when the user's own account calls it.
- [The code](https://etherscan.io/address/0x8f3281fc68f716a2bf0a0bde93ddc9ec11a8d480#code) never asks the user's account for its own signature check; it only recovers the ECDSA signer.

## Reviewer notes

### Mechanism

derisk (contracts/DeriskRouter.sol, lines 61-86): when msg.sender != userWallet (line 64) it requires lastExecutedNonce[userWallet][token] < nonce (line 66), isExecutor[msg.sender] (line 67) and signatureDeadline >= block.timestamp (line 68), builds the digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH with userWallet, token, nonce and signatureDeadline (line 69), recovers the signer with ECDSA.recover (line 70) and reverts INVALID_SIGNATURE unless it equals userWallet (line 71). ECDSA.recover calls the ecrecover precompile (ECDSA.sol line 142) and treats address(0) as invalid (lines 143-144). When msg.sender == userWallet the block at lines 65-72 is skipped and the same swap runs (line 78); afterwards feeCollector gets the fee (line 82) and userWallet the rest (line 83). Under EIP-8151 ecrecover returns empty output for an account with real code, so that user's signed orders revert while its direct call still works; an EIP-7702 delegation still recovers. No ERC-1271 call exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: no isValidSignature call in the source, neither selector (0x1626ba7e, 0x20c13b0b) is in the bytecode, and the same wrong-signer call reverts INVALID_SIGNATURE with and without ERC-1271-answering code at the user address.
- Ruled out: a fixed gas cap on the recovery: the bytecode's only call to the ecrecover precompile forwards GAS (STATICCALL to 0x01), so no literal amount below the new price is given; the dossier holds no replay.
- Ruled out: a signature checked later after another party relied on it: the signature is checked in the same call that runs the swap, and no other function takes a signature.
- Ruled out: a missing direct path: a call from the user's own address with an expired deadline (0), nonce 0 and an empty signature skips the block and reaches the swap, reverting there only on zero input.
- Ruled out: another signed function: only derisk calls ECDSA.recover; the setters are owner-only and take no signature.
- Ruled out: an unused implementation: this is not a proxy (no DELEGATECALL opcode, no upgrade selector), no other address runs this code (copies 1), and the code runs here; the row records 0 transactions in the 90 days to the block and no use leads.
- Ruled out: a fault usable today: the signed path only swaps the named user's token through the fixed token/WETH pair and sends the proceeds to that user, minus a fee to feeCollector; a signature cannot direct funds elsewhere, and the direct path needs msg.sender == userWallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
