---
id: sprotum-cae7264d-rotate-signer-before-migrating
format: 2
title: Sprotum presale mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  name: Sprotum
  code: verified
  code_url: https://etherscan.io/address/0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x33380d5feb98b26bd659023b80bb7acdeb5d6103'
value:
  usd: 32
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with setSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  file: src/Sprotum.sol
  line: 194
  has: return ECDSA.recover(digest, _signature);
  says: the presale signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  file: src/Sprotum.sol
  lines:
  - 143
  - 147
  has: signerAddress ==
  says: mintPresale requires the recovered address to equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: state-guard
  source: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  file: src/Sprotum.sol
  line: 140
  has: saleState == SaleState.Presale || saleState == SaleState.Public
  says: the presale mint is open in the Presale and Public states
  for:
  - what
- id: sale
  call: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  fn: saleState()(uint8)
  is: '2'
  says: the sale state is Public at the block
  for:
  - what
- id: supply
  call: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  fn: totalSupply()(uint256)
  is: '12'
  says: 12 tokens are minted, far below the cap of 16,665
  for:
  - notes
- id: signer
  call: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  fn: signerAddress()(address)
  is: '0x96643cfaf9c58a10aea273d3019a79849031994f'
  says: the stored signer key at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0x96643cfaf9c58a10aea273d3019a79849031994f'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x96643cfaf9c58a10aea273d3019a79849031994f'
  is: 0
  says: the signer account has a nonce of 0
  for:
  - notes
- id: signer-then
  call: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  fn: signerAddress()(address)
  at: 17520950
  is: '0x96643cfaf9c58a10aea273d3019a79849031994f'
  says: the same signer key was set when the 2023 presale mint ran
  for:
  - evidence-2
- id: tx
  tx: '0xe8d4b63337843e42e18b432bd30d4b395748ce3e4e6c20d8033d0bf9e5649bf1'
  to: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  ok: true
  says: a presale mint (selector 0xbc6cb080) to this contract succeeded
  for:
  - evidence-2
- id: setter
  source: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  file: src/Sprotum.sol
  lines:
  - 205
  - 207
  has: function setSignerAddress(address _signer) external onlyOwner
  says: the owner can replace the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  fn: owner()(address)
  is: '0x33380d5feb98b26bd659023b80bb7acdeb5d6103'
  says: the owner that can set a new signer
  for:
  - action
  - justification
  - what
  - whose
- id: owner-code
  code: '0x33380d5feb98b26bd659023b80bb7acdeb5d6103'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x33380d5feb98b26bd659023b80bb7acdeb5d6103'
  is: 9
  says: the owner account has a nonce of 9
  for:
  - action
- id: permitted
  call: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  fn: permittedAccounts(address)(bool)
  args:
  - '0x96643cfaf9c58a10aea273d3019a79849031994f'
  is: 'false'
  says: the signer is not a permitted account and cannot call gift
  for:
  - notes
- id: withdraw
  source: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  file: src/Sprotum.sol
  lines:
  - 228
  - 232
  has: sendEther(WITHDRAWAL_ADDRESS, address(this).balance);
  says: the owner withdraws the whole ETH balance to a fixed withdrawal address
  for:
  - whose
- id: withdrawal-address
  source: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  file: src/Sprotum.sol
  lines:
  - 52
  - 53
  has: '0x33380D5FeB98B26bD659023B80BB7aCdEb5d6103'
  says: the withdrawal address is the owner's account
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  is: '18000000000000000'
  says: the contract holds 0.018 ETH of mint revenue
  for:
  - whose
- id: oz
  source: '0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: v4.9.0
  says: the ECDSA library is OpenZeppelin 4.9.0, which calls ecrecover and has no ERC-1271 branch
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cae7264d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sprotum presale signer: OZ 4.9 ECDSA, owner can setSignerAddress; PQ-17 INFORMATIONAL. Refuter
    agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Sprotum presale signer: OZ 4.9 ECDSA, owner can setSignerAddress; PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "1193cbab97eb0fe1fb3a252c8756b7dc7fa529fd89cbcbe3e87ab7de81f88b1f"
related: []
---

## What happens

Sprotum's presale mint, open at the block, needs an allocation signed with ECDSA by one stored signer key. If that signer's account takes real code, presale mints fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [mintPresale](https://etherscan.io/address/0xcae7264d5be88a52ff6d774a9cb2c276a0fe24ed#code) requires the ECDSA-recovered address to equal signerAddress, which the owner replaces with setSignerAddress.
- [A presale mint](https://etherscan.io/tx/0xe8d4b63337843e42e18b432bd30d4b395748ce3e4e6c20d8033d0bf9e5649bf1) succeeded in June 2023 with the same signer key that is set at the block.

## Reviewer notes

### Mechanism

mintPresale (src/Sprotum.sol, lines 134-163) is open while saleState is Presale or Public (line 140); saleState is Public (2) at the block, and 12 of 16,665 tokens are minted. _verifyPresaleSignature (lines 186-195) hashes (minter, allocation) with EIP-712 and returns ECDSA.recover (OpenZeppelin 4.9.0 ECDSA, ecrecover only, no ERC-1271 branch). Line 144 requires that address to equal the stored signerAddress, 0x96643cfaf9c58a10aea273d3019a79849031994f, an account with no code and a nonce of 0. setSignerAddress (lines 205-207) is onlyOwner; the owner is 0x33380d5feb98b26bd659023b80bb7acdeb5d6103, an account with no code and a nonce of 9. Under EIP-8151 the recovery returns nothing once the signer's account has real code, so the comparison fails and presale mints revert until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyPresaleSignature calls OpenZeppelin 4.9.0 ECDSA.recover only (lines 186-195), so no signature checker asks the signer's code.
- Ruled out: a closed path: saleState is Public (2), MAX_SUPPLY is 16,665 and totalSupply is 12 at the block, and the signer is set; the path is live, though nothing called the contract in the 90 days to the block.
- Ruled out: PQ-19 (a direct call for the same act): the signer key holder has no direct call that grants allocations; it is not a permitted account, so it cannot call gift. The owner's gift and the paid mintPublicSale are other parties' paths, so the recovered address is compared with a stored key and PQ-17 applies.
- Ruled out: an effect with nobody migrating: the recovery forwards all gas through Solidity's ecrecover, and no replay is listed; the dossier shows no fixed gas amount.
- Ruled out: a separate issue not filed here: the onlyEOA modifier (line 31) rejects minters whose accounts have code, including EIP-7702 delegations; this concerns minters, not the signer key, and is not an EIP-8151 effect.
- Ruled out: copies: the dossier lists no other address running this code (family of 1).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
