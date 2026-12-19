---
id: vault-816f7224-rotate-signer-before-migrating
format: 2
title: 'Orderly vault: replace the swap signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the swap signer moves its account to real code; the owner Safe can set a new
  swap signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  name: Vault
  project: orderly-network
  label: 'Orderly Network: Vault'
  code: verified
  code_url: https://etherscan.io/address/0xde5ce5dd048596e46ff671b13317acc3c5b59b01#code
  proxy_of: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  copies: 2
  family: de3f7a67285bf43cf0b963df0652511c
  upgradeable: 'yes'
  admin: '0xa2ea0a58b083c492adc91a687fac8b53adb7c0fd'
value:
  usd: 4463724
  whose: users
  basis: held
activity:
  txs_90d: 1434
impact: liveness
action: Set a new swap signer with setSwapSigner from the owner Safe before the current signer's account moves to
  real code.
evidence_level: source
checks:
- id: orderly
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/vaultSide/Vault.sol
  line: 21
  has: /// @author Orderly_Rubick, Orderly_Zion
  says: the verified source names Orderly's authors
  for:
  - what
- id: users-doc
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/vaultSide/Vault.sol
  lines:
  - 22
  - 25
  has: /// @notice Vault is responsible for saving user's erc20 token.
  says: the vault keeps users' tokens; users deposit and withdrawals come through the cross-chain manager
  for:
  - evidence-3
  - whose
- id: deposit-pull
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/vaultSide/Vault.sol
  line: 401
  has: tokenAddress.safeTransferFrom(msg.sender, address(this), data.tokenAmount);
  says: a deposit pulls the depositor's tokens into the vault
  for:
  - evidence-3
  - whose
- id: withdraw-pay
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/vaultSide/Vault.sol
  line: 503
  has: tokenAddress.safeTransfer(data.receiver, amount);
  says: a withdrawal pays the user's receiver from the vault
  for:
  - whose
- id: opcheck
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/vaultSide/Vault.sol
  line: 117
  has: 'require(msg.sender == swapOperator, "Vault: Only swap operator can call");'
  says: only the swap operator can send a swap
  for:
  - evidence-1
  - what
- id: verify
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/vaultSide/Vault.sol
  line: 794
  has: if (!DelegateSwapSignature.validateDelegateSwapSignature(swapSigner, data)) revert InvalidSwapSignature();
  says: every swap is checked against the stored swapSigner
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/library/DelegateSwapSignature.sol
  line: 25
  has: address recoveredAddress = ECDSA.recover(digest, data.v, data.r, data.s);
  says: the swap signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/library/DelegateSwapSignature.sol
  line: 26
  has: return recoveredAddress == expectedSigner;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ozzero
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 154
  has: if (signer == address(0)) {
  says: a recovery that gives no address is an invalid signature
  for:
  - what
- id: ozrevert
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature, so the swap reverts
  for:
  - what
- id: setter
  source: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  file: src/vaultSide/Vault.sol
  lines:
  - 771
  - 773
  has: function setSwapSigner(address _swapSigner) public override onlyOwner {
  says: the owner replaces the swap signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-owner
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  data: '0x80ca29f4000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
  is: 0x
  says: setSwapSigner sent by the owner Safe succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-plain
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  data: '0x80ca29f4000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: owner
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  fn: owner()(address)
  is: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
  says: the vault's owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
  is: contract
  says: the owner is a contract (a Safe)
  for:
  - notes
- id: safe-threshold
  call: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - evidence-2
  - justification
- id: safe-owners
  call: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
  fn: getOwners()(address[])
  is:
  - '0x71884086cfacc370cf5ec34363bf3938c6c6d888'
  - '0x18745f37e822f2a8fa634f2b5cffb9b0cc273a8e'
  - '0x7ac4cdaf979c525cccfa9e5a474b0173bd960aad'
  says: the owner Safe has 3 owners
  for:
  - notes
- id: safe-nonce
  call: '0x4e834ca9310d7710a409638a7aa70cb22f141df3'
  fn: nonce()(uint256)
  is: '138'
  says: the owner Safe has run 138 transactions, so it is live
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  fn: swapSigner()(address)
  is: '0x8c4d6660946b028860f5e01fc60fea18ef3bbdff'
  says: the stored swap signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x8c4d6660946b028860f5e01fc60fea18ef3bbdff'
  is: empty
  says: the swap signer has no code today
  for:
  - justification
- id: operator
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  fn: swapOperator()(address)
  is: '0x81698d4be3c2cde0fbd2cc457ba1aa0d5df11ddd'
  says: the stored swap operator
  for:
  - what
- id: op-only
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  fn: delegateSwap((bytes32,uint256,bytes32,uint256,address,uint256,bytes,bytes32,bytes32,uint8))()
  args:
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '1'
    - '0xd6aca1be9729c13d677335161321649cccae6a591554772516700f986f942eaa'
    - '1'
    - '0x0000000000000000000000000000000000000001'
    - '0'
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '27'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Vault: Only swap operator can call'
  says: a swap from anyone but the operator is refused
  for:
  - evidence-1
  - what
- id: no-sig
  call: '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  fn: delegateSwap((bytes32,uint256,bytes32,uint256,address,uint256,bytes,bytes32,bytes32,uint8))()
  args:
  - - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '1'
    - '0xd6aca1be9729c13d677335161321649cccae6a591554772516700f986f942eaa'
    - '1'
    - '0x0000000000000000000000000000000000000001'
    - '0'
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - '27'
  from: '0x81698d4be3c2cde0fbd2cc457ba1aa0d5df11ddd'
  reverts_with: '0x06a0cf4a'
  says: the operator itself is refused without the signer's signature (InvalidSwapSignature)
  for:
  - evidence-1
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  is: '3283949271939'
  says: the vault holds 3,283,949.27 USDC
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  is: '783371213119'
  says: the vault holds 783,371.21 USDT
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x816f722424b49cf1275cc86da9840fbd5a6167e9'
  is: '220350863890008109940'
  says: the vault holds 220.35 ETH
  for:
  - evidence-3
- id: impl-owner
  call: '0xde5ce5dd048596e46ff671b13317acc3c5b59b01'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation is not initialized on its own
  for:
  - notes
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
- who: r-816f7224, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault (EIP-1967 proxy of verified Vault 0xde5c...9b01; users'' deposits 3,283,949 USDC, 783,371
    USDT, 220.35 ETH). delegateSwap/delegateSwapWithExpiration admit only the swap operator EOA 0x8169...1ddd, then
    require an ECDSA signature (OZ 4.8, reverts on a zero recovery) from the stored swapSigner 0x8c4d...bdff (no
    code, nonce 0); no ERC-1271. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: only swaps
    stop, and only if the signer moves its own account to code; withdrawals take no signature. The owner, a live
    2-of-3 Safe 0x4e83...1df3 (nonce 138), can call setSwapSigner (succeeds from the owner at the block). Not PQ-19:
    no signature-free path does the swap. The implementation is uninitialised (owner zero), so this proxy is the
    row. Refuter agreed with no objection.'
related: []
---

## What happens

Orderly's vault swaps its tokens only when the swap operator sends the swap with an ECDSA signature of the stored swap signer. If that signer's account takes real code, every swap reverts until the owner Safe sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [delegateSwap](https://etherscan.io/address/0xde5ce5dd048596e46ff671b13317acc3c5b59b01#code) admits only the swap operator, then requires the recovered address to equal the stored swapSigner.
- [setSwapSigner](https://etherscan.io/address/0xde5ce5dd048596e46ff671b13317acc3c5b59b01#code) is owner-only; the owner is a 2-of-3 Safe that has run 138 transactions.
- The [vault](https://etherscan.io/address/0x816f722424b49cf1275cc86da9840fbd5a6167e9) holds about 3.28 million USDC, 783,000 USDT and 220 ETH that users deposited.

## Reviewer notes

### Mechanism

delegateSwap and delegateSwapWithExpiration (Vault.sol 818-837) require msg.sender == swapOperator (line 117), then _internalDelegateSwap -> _validateSwap -> _verifySwapSignature (line 794) calls DelegateSwapSignature.validateDelegateSwapSignature(swapSigner, data): it hashes tradeId, chainid, token, amount, target, value and calldata, recovers with OpenZeppelin ECDSA.recover (line 25) and compares with swapSigner (line 26). ECDSA.recover reverts 'ECDSA: invalid signature' when ecrecover returns zero (ECDSA.sol 152-154, 27), so under EIP-8151 a swap signer with real code makes every swap revert. On success the vault approves the target for the input token and calls it with the signed calldata (lines 843-859). setSwapSigner (771-773) is onlyOwner; owner() is the Safe 0x4e83...1df3 (v1.3.0, threshold 2 of 3, nonce 138), and a call of setSwapSigner from it succeeds at the block. The swap signer 0x8c4d...bdff has no code and is the address the dossier saw recovered 56 times. The operator 0x8169...1ddd is checked as msg.sender, which EIP-8151 does not change. Deposits and withdrawals take no signature here (withdraw is onlyCrossChainManager), so they keep working.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a swap signer with code: validateDelegateSwapSignature has only the ECDSA branch (DelegateSwapSignature.sol 24-26).
- Ruled out: a direct, signature-free swap: a plain caller is refused ('Vault: Only swap operator can call') and the operator with a bad signature is refused (InvalidSwapSignature); the owner can only replace the operator or the signer (lines 766-773).
- Ruled out: a signer already affected: swapSigner 0x8c4d...bdff has empty code at the block.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls ecrecover with all remaining gas (ECDSA.sol 152); no fixed gas.
- Ruled out: the implementation 0xde5ce5dd...9b01 used on its own: its owner() and swapSigner() are zero at the block; this proxy is the row.
- Ruled out: delegateSigner's code-length checks (lines 607-614) only emit an event and do not recover a signature; EIP-8151 does not change them.
- Ruled out: the older card for this row rated LOW; under the rulings a key holder that must move its own account to code first is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
