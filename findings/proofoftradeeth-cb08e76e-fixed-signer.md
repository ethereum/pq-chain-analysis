---
id: proofoftradeeth-cb08e76e-fixed-signer
format: 2
title: USDT claims stop if the contract's fixed signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  name: ProofOfTradeETH
  code: verified
  code_url: https://etherscan.io/address/0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdfa658fc1754fe47f6d8a1de75d0e84c71abfedd'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing account free of real code or move claim payouts to a new deployment first; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: claim-sig
  source: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  file: ProofOfTradeETH.sol
  lines:
  - 444
  - 445
  has: require(isValidData(data, _sig), "Invalid Signature");
  says: a claim requires the submitted signature to be valid for the claim data
  for:
  - what
- id: pause-gate
  source: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  file: ProofOfTradeETH.sol
  line: 442
  has: require(Pause == false, "Contract is paused");
  says: a claim first requires the contract not to be paused
  for:
  - what
- id: claim-pay
  source: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  file: ProofOfTradeETH.sol
  line: 449
  has: USDT.transfer(msg.sender, _receiveAmount);
  says: a valid claim pays USDT to the caller in the same call
  for:
  - what
- id: ecrecover-line
  source: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  file: ProofOfTradeETH.sol
  line: 558
  has: return ecrecover(message, v, r, s);
  says: recovery is the ecrecover precompile, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  file: ProofOfTradeETH.sol
  line: 563
  has: return (recoverSigner(message, sig) == signerAddress);
  says: the signature is accepted only when it recovers the stored signing address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-line
  source: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  file: ProofOfTradeETH.sol
  line: 401
  has: address private signerAddress = 0x960A4406d23Cb0cced0584B769bde13de60F27c5;
  says: the signing address is written once, at declaration
  for:
  - what
- id: sweep
  source: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  file: ProofOfTradeETH.sol
  lines:
  - 603
  - 604
  has: IERC20(_token).transfer(msg.sender, _amount);
  says: the owner can sweep any token to their own address
  for:
  - whose
- id: signer-slot
  storage: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  slot: '4'
  is: '0x000000000000000000000000960a4406d23cb0cced0584b769bde13de60f27c5'
  says: the signing address stored at the block is still the one set at deployment
  for:
  - what
- id: not-proxy
  storage: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: the contract is not a proxy'
  for:
  - action
  - justification
  - upgradeable
- id: not-paused
  call: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  fn: Pause()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: owner
  call: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  fn: owner()(address)
  is: '0xdfa658fc1754fe47f6d8a1de75d0e84c71abfedd'
  says: the owner that can pause the contract and sweep its tokens
  for:
  - whose
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  is: 7400000
  says: the contract holds 7,400,000 raw USDT, 7.4 USDT at 6 decimals
  for:
  - whose
- id: signer-code
  code: '0x960a4406d23cb0cced0584b769bde13de60f27c5'
  is: empty
  says: the signing account has no code at the block
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x960a4406d23cb0cced0584b769bde13de60f27c5'
  is: 0
  says: the signing account has never sent a transaction
  for:
  - notes
- id: no-setter
  selector: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  fn: setSigner(address)()
  absent: true
  says: the runtime code has no function under the common signer-setter name
  for:
  - action
  - justification
- id: claim-tx
  tx: '0x00e0bc84a6c2b2118fc6b8c1880b515267607177f09a8f8455804d42817ccde0'
  to: '0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c'
  ok: true
  says: a real claim paid its caller in March 2023
  for:
  - evidence-2
- id: "who-sends"
  source: "0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c"
  file: "ProofOfTradeETH.sol"
  line: 449
  has: "USDT.transfer(msg.sender, _receiveAmount);"
  says: "Claim acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cb08e76e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ProofOfTradeETH: claims pay USDT only when a signature recovers the one signing address written
    at declaration (slot 4, a key account with no code and no transactions), and the source has no writer for it,
    so if that account takes real code every claim reverts for good. Moved to fixed-signer, PQ-17 INFORMATIONAL:
    the row''s rotate-signer issue matched an Apollox template, but no rotation function exists. Dormant (2 claims
    ever, March 2023; 0 calls in 90 days) with an active owner who can sweep the 7.4 USDT via Save; filed as live
    with the dormancy stated. PQ-15 ruled out (the signature is checked in the same call that pays, and the owner
    can already void a voucher without migrating). project and label left empty rather than guessed. Refuter agreed;
    no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the verified source's Claim requires ecrecover to return the deployment-time signer with no setter for it, the real March 2023 claim ran through this check, and the signer account still holds no code"
  claims: "529fbc896c60e2a351471000b2c03e552be930d408852450f31affe286a8434d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "5f3c8ed3093f6beff10d5554e2e8e0620eda13af49fc8017abd1506acebfcdd7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the claim; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "f4c750d34703924005c40ef8f82168e6f364ef11c8564078e5cca02df61b1af1"
related: []
---

## What happens

It pays USDT claims only when the signature recovers the one signer set at deployment, with no setter. If that account takes real code, every claim fails. Claimants cannot make it vouch. Claims are open at this block: the contract is not paused and its signer is a plain account.

## Evidence

- The [verified source](https://etherscan.io/address/0xcb08e76e83ac8e524f84fa6d88c0fca9f80d621c#code) accepts a claim only when ecrecover returns the stored signing address.
- A [real claim](https://etherscan.io/tx/0x00e0bc84a6c2b2118fc6b8c1880b515267607177f09a8f8455804d42817ccde0) paid its caller in March 2023 through this check.

## Reviewer notes

### Mechanism

Claim (line 437) requires the contract not to be paused (442), builds data as the claim string plus the decimal receive amount (443), requires the key unclaimed (444) and a valid signature (445): isValidData hashes data and requires recoverSigner(message, sig) == signerAddress (563), plain ecrecover (558) with no ERC-1271 branch. It then marks the key used (448) and pays USDT to the caller (449). signerAddress is private, written once at declaration (401) to 0x960a4406d23cb0cced0584b769bde13de60f27c5 (storage slot 4 at the block), and no function writes it again; the verified source is one file (contract lines 392-605) whose other functions only set USDT, the ByBit deposit address (399) and the pause flag, and sweep any token to the owner (Save, 603). Not a proxy: the EIP-1967 implementation slot is empty. At block 26,438,999: Pause is false; the contract holds 7,400,000 raw USDT; the owner is 0xdfa658fc1754fe47f6d8a1de75d0e84c71abfedd (nonce 44); the signer has no code and nonce 0, so it signs off-chain and is presumed live. The study's records show two recoveries, both in March 2023 (blocks 16,764,204 and 16,764,491), and no calls in the 90 days to the block. Under EIP-8151 ecrecover returns nothing for an account with real code, so the equality fails and every claim reverts 'Invalid Signature'; the stored key cannot be replaced here, so payouts would need a new deployment. Amended text: claimants send the key's signature and lose the claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route for a signer with code: the only acceptance is equality between the ecrecover result and the stored signer (lines 558, 563); no wallet-signature branch exists.
- Ruled out: A way to replace the key: the verified source (one file, contract lines 392-605) writes signerAddress only in its declaration (401); SetUSDT, SetByBitAddress and SetPause touch other variables, and the runtime code has no setSigner(address) selector.
- Ruled out: A proxy or upgrade path: the EIP-1967 implementation slot is empty and the code makes no delegatecall (the study's scan found none), so only a new deployment can carry a new key.
- Ruled out: A closed path: Pause is false at the block and the signer is a plain account (no code, nonce 0), so the signed claim path is open.
- Ruled out: A second payout path: Deposit takes USDT in and forwards it to the ByBit deposit address; Save moves tokens out to the owner only; no function pays a claim without the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
