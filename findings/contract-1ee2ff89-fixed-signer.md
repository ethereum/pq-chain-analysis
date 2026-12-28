---
id: contract-1ee2ff89-fixed-signer
format: 2
title: Blade pool stops swaps if its fixed quote signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, traders lose the swap, deposit or one-asset exit and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  name: "BladeApproximateExchange"
  code: verified
  code_url: https://etherscan.io/address/0x1ee2ff898b0780267c332eec21cea15b1355fc36#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa372e7f8ba1f0377667c8c52fea2bc3e271a0e68'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the quote signer's account free of real code (an EIP-7702 delegation keeps working), or retire this
  pool first.
evidence_level: bytecode
checks:
- id: const
  bytecode: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  has: 7f00000000000000000000000008938a61ba9523298dbcacee0cda5b371fb7f1f86135ed56
  says: the signer is a constant pushed into the signature check routine
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  has: 5b9050816001600160a01b0316816001600160a01b031614611dc057
  says: the recovered address is compared with the signer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call
  for:
  - what
- id: getter
  call: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  fn: DESIGNATED_SIGNER()(address)
  is: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  says: the designated signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x08938a61ba9523298dbcacee0cda5b371fb7f1f8'
  is: empty
  says: the signer has no code today
  for:
  - action
  - justification
- id: swap
  selector: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  fn: swap(address,address,uint256,uint256,uint256,address,(uint8,bytes32,bytes32),bytes)
  says: swap takes a signature
  for:
  - what
- id: deposit
  selector: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  fn: deposit(address,uint256[],uint256,uint256,uint256,(uint8,bytes32,bytes32),bytes)
  says: deposit takes a signature
  for:
  - what
- id: wsa
  selector: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  fn: withdrawSingleAsset(address,uint256,address,uint256,uint256,(uint8,bytes32,bytes32),bytes)
  says: withdrawSingleAsset takes a signature
  for:
  - what
- id: supply
  call: '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  is: '0'
  says: no ETH held
  for:
  - justification
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  is: '0'
  says: no WETH held
  for:
  - justification
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  is: '0'
  says: no USDC held
  for:
  - justification
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  is: '0'
  says: no USDT held
  for:
  - justification
  - what
- id: tok4
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1ee2ff898b0780267c332eec21cea15b1355fc36'
  is: '0'
  says: none of the fourth listed token held
  for:
  - justification
  - what
- id: "who-sends"
  source: "0x1ee2ff898b0780267c332eec21cea15b1355fc36"
  file: "contracts/base/BladeCommonExchange.sol"
  line: 269
  has: "IERC20(tokenAt(i)).safeTransferFrom(msg.sender, address(this), transferAmount);"
  says: "transmitAndDeposit acts for its sender: traders send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1ee2ff89, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Blade pool (Blade LP Token): swaps, deposits and single-asset withdrawals require
    an ECDSA signature from a signer constant in the code (0x0893...f1f8), recovered with all gas and with no ERC-1271
    path or setter. Migration notice (PQ-17), INFORMATIONAL; trading not halted, the pool holds nothing and its
    LP supply is 0. whose empty. Refuter agreed; no corrections. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All checks ok: const/recover/match show ecrecover compared with the PUSH32 signer, no1271 no ERC-1271, supply/eth/weth/usdc/usdt/tok4 zero; PQ-17 fits a code-fixed quote signer."
  claims: "5fea21221aa65f86b7a96872e02280b95057285272c131f6aaa2c90571844c17"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer is a code constant backed by the getter, the signer account is code-less, and the pool holds nothing (ETH, four tokens, zero supply) at the block"
  claims: "496c0c56c5f569afe997c196f4d9157bf84489ee9d3862ef366c480283d03f4b"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pool holds no ETH, WETH, USDC, USDT or fourth token and has zero pool-token supply, so nobody's funds sit behind the signature; signer is a bytecode constant; 16 checks ok."
  claims: "fb8b93a77b3660c155ef64f471e58586cfd6286722139ff97c8a605af9dc09af"
related: []
---

## What happens

This Blade pool runs swaps, deposits and single-asset withdrawals only with an ECDSA signature of one signer written into its code, with no setter. If that signer's account takes real code, they stop. Traders cannot make it vouch. It holds no tokens and has no pool tokens outstanding.

## Evidence

- The [contract code](https://etherscan.io/address/0x1ee2ff898b0780267c332eec21cea15b1355fc36#code) recovers the signer with ecrecover and compares it with an address fixed in the code.
- Its [pool token](https://etherscan.io/address/0x1ee2ff898b0780267c332eec21cea15b1355fc36#readContract) has a total supply of zero.

## Reviewer notes

### Mechanism

The code was read from the bytecode. Four internal paths jump to one routine (0x29df) that pushes the signer 0x0893...f1f8 as a PUSH32 constant and calls the check at 0x35ed. That check recovers the digest with ecrecover (STATICCALL to 0x01 with all remaining gas) and compares the result with the signer; if it differs it recovers again over the digest hashed with tx.origin, and reverts SignatureValidation() if that also differs. The signer getter DESIGNATED_SIGNER returns the same constant. The code has no DELEGATECALL and no upgrade selector, so nothing can replace the signer. swap, sellEthForToken, sellTokenForEth, deposit, depositSingleAsset, withdrawSingleAsset and their transmit variants take a (v,r,s) signature argument. burnToWithdraw and unlockDeposit take no signature; at the block the pool token supply is zero, so burnToWithdraw reverts on a division by zero and there is nothing to withdraw. The owner is a contract (a proxy); owner functions seen are setTriageRole, takeFees, transferOwnership and renounceOwnership, none touches the signer. The signer has no code and nonce 0 at the block. Amended text: traders need the key's signature and lose the swap, deposit or one-asset exit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the code, and both comparisons use ecrecover only.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL forwards GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: funds locked: the pool holds no ETH, WETH, USDC, USDT or the fourth listed token, and no pool tokens exist.
- Ruled out: an implementation used by proxies: the code holds the signer as a constant and has no initializer; the tool found no proxy pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
