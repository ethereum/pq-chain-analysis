---
id: dexvaultv1-ec0377a6-rotate-signer-before-migrating
format: 2
title: DEXVaultV1 withdrawal signers must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; the owner Safe can replace all three signers
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  name: DEXVaultV1
  code: verified
  code_url: https://etherscan.io/address/0x3afa86022a76e8ca6db1b530a93e33de2081428e#code
  proxy_of: '0x3afa86022a76e8ca6db1b530a93e33de2081428e'
  copies: 2
  family: 06599eb90bb08b3db5f36ee14279b564
  upgradeable: 'yes'
  admin: '0xd2f73c7a0e63294953382350c06c2d87f0242a19'
value:
  usd: 780004
  whose: users
  basis: held
activity:
  txs_90d: 3534
impact: liveness
action: Replace a signer with changeSigners from the owner Safe before that signer's account moves to real code.
evidence_level: executed
checks:
- id: ecdsa-eth
  source: '0x3afa86022a76e8ca6db1b530a93e33de2081428e'
  file: contracts/1.1/DEXVaultV1.sol
  lines:
  - 226
  - 230
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: withdrawETH recovers each signature with ECDSA and requires the named, stored signer
  for:
  - justification
  - what
- id: ecdsa-erc20
  source: '0x3afa86022a76e8ca6db1b530a93e33de2081428e'
  file: contracts/1.1/DEXVaultV1.sol
  lines:
  - 304
  - 308
  has: require(isAllowedSigner(signer), "not allowed signer");
  says: withdrawERC20 recovers each signature with ECDSA and requires a stored signer
  for:
  - evidence-1
  - what
- id: two
  source: '0x3afa86022a76e8ca6db1b530a93e33de2081428e'
  file: contracts/1.1/DEXVaultV1.sol
  lines:
  - 278
  - 283
  has: require(allSigners[0] != allSigners[1], "can not be same signer");
  says: a withdrawal needs at least two signatures from two different signers
  for:
  - what
- id: allowed
  source: '0x3afa86022a76e8ca6db1b530a93e33de2081428e'
  file: contracts/1.1/DEXVaultV1.sol
  lines:
  - 429
  - 437
  has: if (signers[i] == signer) {
  says: isAllowedSigner compares the recovered address with the stored signers
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x3afa86022a76e8ca6db1b530a93e33de2081428e'
  file: contracts/1.1/DEXVaultV1.sol
  lines:
  - 399
  - 419
  has: function changeSigners(address[] memory allowedSigners) external onlyOwner {
  says: the owner replaces all three signers with changeSigners
  for:
  - action
  - justification
- id: signers
  call: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  fn: getSigners()(address[])
  is:
  - '0xf1606618d45cc1d394f6d65087b92212853dcd00'
  - '0xcae7a923497e9218c4353697fca3ab61988a4cae'
  - '0x200c2d2ca3177d94eb1e88f664713068202f41e1'
  says: the vault stores three signers
  for:
  - what
- id: s1code
  code: '0xf1606618d45cc1d394f6d65087b92212853dcd00'
  is: empty
  says: signer 0xf160...dcd00 has no code
  for:
  - notes
- id: s2code
  code: '0xcae7a923497e9218c4353697fca3ab61988a4cae'
  is: empty
  says: signer 0xcae7...a4cae has no code
  for:
  - notes
- id: s3code
  code: '0x200c2d2ca3177d94eb1e88f664713068202f41e1'
  is: empty
  says: signer 0x200c...f41e1 has no code
  for:
  - notes
- id: no1271
  bytecode: '0x3afa86022a76e8ca6db1b530a93e33de2081428e'
  has: 1626ba7e
  absent: true
  says: the vault code has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: owner
  call: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  fn: owner()(address)
  is: '0xD2F73C7A0e63294953382350c06C2d87F0242A19'
  says: the Safe 0xd2f7...42a19 owns the vault
  for:
  - action
  - evidence-3
  - justification
- id: safever
  call: '0xd2f73c7a0e63294953382350c06c2d87f0242a19'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - evidence-3
- id: safethr
  call: '0xd2f73c7a0e63294953382350c06c2d87f0242a19'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 owner signatures
  for:
  - evidence-3
  - justification
- id: safeowners
  call: '0xd2f73c7a0e63294953382350c06c2d87f0242a19'
  fn: getOwners()(address[])
  is:
  - '0x41646d78c91f116ec170929556495ae378100d91'
  - '0x84217fa20395ad759c04b856c2618f11458ca205'
  - '0x9c846d5af313c02f65c2f56fa4957b89d020a5a9'
  - '0xc0fd410f546991449cd1592eb2c173b34e6afd13'
  - '0x14cd968bbbaa32a073d216cf63031521d2779adc'
  says: the Safe has five owners
  for:
  - evidence-3
- id: safenonce
  call: '0xd2f73c7a0e63294953382350c06c2d87f0242a19'
  fn: nonce()(uint256)
  is: '10'
  says: 'the Safe has executed 10 transactions: it is live'
  for:
  - evidence-3
  - justification
- id: rot-ok
  call: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  fn: changeSigners(address[])()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '0x2222222222222222222222222222222222222222'
    - '0x3333333333333333333333333333333333333333'
  from: '0xd2f73c7a0e63294953382350c06c2d87f0242a19'
  is: ''
  says: the owner Safe can replace the signers at the block
  for:
  - action
  - evidence-3
  - justification
- id: rot-dead
  call: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  fn: changeSigners(address[])()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - '0x2222222222222222222222222222222222222222'
    - '0x3333333333333333333333333333333333333333'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: any other account cannot
  for:
  - action
- id: ownerexit
  call: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  fn: withdrawERC20TokenByOwner(address,address,uint256)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xd2f73c7a0e63294953382350c06c2d87f0242a19'
  - '384895558024'
  from: '0xd2f73c7a0e63294953382350c06c2d87f0242a19'
  is: true
  says: the owner can move the vault's tokens without the signers
  for:
  - notes
- id: paused
  call: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: implowner
  call: '0x3afa86022a76e8ca6db1b530a93e33de2081428e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation is not initialized on its own
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  is: '126189074064277066586'
  says: the vault holds 126.19 ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  is: '384895558024'
  says: the vault holds 384,895.56 USDT
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  is: '167816303971'
  says: the vault holds 167,816.30 USDC
  for:
  - what
- id: deposits
  logs: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  topic: '0x7cfff908a4b583f36430b25d75964c458d8ede8a99bd61be750e97ee1b2f3a96'
  from: 26437000
  to: 26438999
  min: 10
  says: the vault logged ten user deposits, from ten different accounts, in its last 2,000 blocks
  for:
  - whose
- id: wtx
  tx: '0x0e3b8237b1071b088bfcd0284c2df02fc6ceb6127bc3279c2b7e68f6c4451a13'
  to: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  ok: true
  says: a relayer's withdrawETH call to the vault succeeded
  for:
  - evidence-2
- id: wtx-log
  logs: '0xec0377a6bc71c4a28288a5cfd307b80c53a7e1e1'
  topic: '0x16976c9767f5174e5289de7594402a1e174ebd2a9622aa3ebafd14e5af4e2ab9'
  from: 26410838
  to: 26410838
  topics:
  - null
  - '0x0000000000000000000000005f7f337111f8413fe25b4e7568e20ce30d932c2b'
  min: 1
  says: that withdrawal paid ETH to its owner account 0x5f7f...32c2b, a user
  for:
  - whose
- id: r-today
  replay: '0x0e3b8237b1071b088bfcd0284c2df02fc6ceb6127bc3279c2b7e68f6c4451a13'
  run: today
  ok: true
  says: the withdrawal succeeds on the fork today
  for:
  - evidence-2
- id: r-8151
  replay: '0x0e3b8237b1071b088bfcd0284c2df02fc6ceb6127bc3279c2b7e68f6c4451a13'
  run: eip8151
  ok: true
  says: it succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: r-code
  replay: '0x0e3b8237b1071b088bfcd0284c2df02fc6ceb6127bc3279c2b7e68f6c4451a13'
  run: eip8151_signer_code
  ok: false
  says: it reverts when signer 0xf160...dcd00 has real code
  for:
  - evidence-2
  - what
- id: r-deleg
  replay: '0x0e3b8237b1071b088bfcd0284c2df02fc6ceb6127bc3279c2b7e68f6c4451a13'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when that signer holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-ec0377a6, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DEXVaultV1 (EIP-1967 proxy of 0x3afa...428e; users'' deposits: 126.19 ETH, 384,895.56 USDT, 167,816.30
    USDC). withdrawETH/withdrawERC20 need ECDSA signatures of 2 different of the 3 stored signers (no ERC-1271);
    all three have no code. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: two signers moving
    to real code stop signed withdrawals; the owner, a 3-of-5 Safe 1.4.1 (nonce 10), can changeSigners and move
    funds directly. Replay 0x0e3b...1a13 passes under EIP-8151 alone, reverts with real code at a signer, passes
    with a delegation. Refuter agreed with no objection.'
related: []
---

## What happens

This vault pays out deposits when two of its three stored signers sign the withdrawal with ECDSA; it holds 126 ETH, 384,896 USDT and 167,816 USDC. A signer whose account takes real code stops counting; once two do, signed withdrawals stop. An EIP-7702 delegation keeps working.

## Evidence

- [withdrawERC20](https://etherscan.io/address/0x3afa86022a76e8ca6db1b530a93e33de2081428e#code) recovers each signature with ECDSA and requires a stored signer; the code has no ERC-1271 check.
- [A withdrawal](https://etherscan.io/tx/0x0e3b8237b1071b088bfcd0284c2df02fc6ceb6127bc3279c2b7e68f6c4451a13) succeeds today and reverts with real code at its signer 0xf1606618...dcd00; with a delegation it succeeds.
- [0xd2f73c7a...42a19](https://etherscan.io/address/0xd2f73c7a0e63294953382350c06c2d87f0242a19), a Safe 1.4.1 with 3 of 5 owners and nonce 10, owns the vault and can call changeSigners.

## Reviewer notes

### Mechanism

ERC-1967 proxy (UUPS) running DEXVaultV1 at 0x3afa86022a76e8ca6db1b530a93e33de2081428e. withdrawETH and withdrawERC20 are sent by relayers; each checks the limits, requires two signatures from different signers, hashes the asset, chain id, recipient, amount, expiry, request id and the vault with the eth_sign prefix, runs ECDSA.recover (all remaining gas) per signature and requires the named signer and a stored one. Stored signers: 0xf1606618d45cc1d394f6d65087b92212853dcd00, 0xcae7a923497e9218c4353697fca3ab61988a4cae, 0x200c2d2ca3177d94eb1e88f664713068202f41e1, no code, nonce 0. changeSigners (onlyOwner) replaces all three; the owner is a Safe 1.4.1, 3 of 5, Safe nonce 10. One migrated signer leaves two; two migrated stop signed withdrawals. The owner's withdrawERC20TokenByOwner and withdrawETHByOwner still move the money: liveness.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: ECDSA.recover only; the implementation bytecode has no 0x1626ba7e.
- Ruled out: breaks-by-itself: the replay under EIP-8151 alone succeeds (174,646 gas today, 180,846 under EIP-8151); the recovery forwards all gas.
- Ruled out: direct-path: signers have no direct function to approve a withdrawal; the signature gates a relayer's payout to a user. The owner Safe's withdrawERC20TokenByOwner (returns true for the whole USDT balance) is the owner's exit, not the signers' act.
- Ruled out: rechecked-later: signatures are checked in the paying transaction; an unsent withdrawal is re-signed.
- Ruled out: replay: the cited transaction calls only this vault's withdrawETH; no other step checks the signer.
- Ruled out: unused-implementation: 0x3afa86022a76e8ca6db1b530a93e33de2081428e has owner zero at the block; the dossier lists no other copy in use.
- Ruled out: old card findings/dexvaultv1-ec0377a6-rotate-signer-before-migrating.md rated LOW; a migration notice is INFORMATIONAL. Same owner Safe and mechanism.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
