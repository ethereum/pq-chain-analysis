---
id: akairo-0267bffd-signed-shortcut-lost
format: 2
title: Akairo's relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The relay checks the signature with ecrecover; an account that takes real code stops verifying. Direct
  calls remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  name: Akairo
  code: verified
  code_url: https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1944a3c7c7f957e9a00685a83cfcbd4d04c67521'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Call the token's functions directly; the relayed path already forwards no ETH and stops verifying for accounts
  with real code.
evidence_level: source
checks:
- id: relay-verify
  source: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  file: NativeMetaTransaction.sol
  lines:
  - 92
  - 99
  has: signer == ecrecover(
  says: verify() compares the address ecrecover returns with the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  file: NativeMetaTransaction.sol
  lines:
  - 56
  - 58
  has: address(this).call(
  says: the relayed call goes to the contract itself with no ETH attached
  for:
  - action
  - evidence-2
- id: mint-price
  source: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  file: Akairo.sol
  lines:
  - 69
  - 71
  has: incorrect value sent
  says: the mint requires the ETH sent with the call to cover the price
  for:
  - notes
- id: relay-valid-sig
  call: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  data: '0x0c53c51c00000000000000000000000054219a621bca1baa2157591e2e0bbc89c8898b2700000000000000000000000000000000000000000000000000000000000000a0ddde29660f5ae225f5c0e640cb87b87bcc92a5f6d9075e9eaec8456da2f3c13e797cf0d68468dd893210790c3bce3b33388b6ec20fb8506920b61f50f18d29ef000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000024a0712d68000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Function call not successful
  says: a relayed mint with a valid signature passes the signature check and fails at the inner call
  for:
  - evidence-2
- id: relay-mint
  call: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  data: '0xa0712d68000000000000000000000000000000000000000000000000000000000000000154219a621bca1baa2157591e2e0bbc89c8898b27'
  from: '0x54219a621bca1baa2157591e2e0bbc89c8898b27'
  reverts_with: incorrect value sent
  says: the calldata the relay hands over, a mint of one with no ETH, fails the price check
  for:
  - action
  - evidence-2
- id: sale-on
  call: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  fn: isSaleActive()(bool)
  is: true
  says: the sale flag is on at the block
  for:
  - what
- id: sold-out
  call: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  fn: totalSupply()(uint256)
  is: 111
  says: all 111 tokens of the 111 cap are minted at the block
  for:
  - what
- id: cap
  source: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  file: ERC721Tradeable.sol
  line: 35
  has: uint256 internal constant MAX_SUPPLY = 111;
  says: the supply cap is 111, a constant in the code
  for:
  - what
- id: transfer-direct
  source: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  file: ERC721.sol
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom guards on ownership or approval, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c'
  file: ERC721.sol
  lines:
  - 136
  - 138
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the calling account, with no signature
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Akairo is a sold-out NFT collection; its sale flag is still on. A holder may sign for a relayer: executeMetaTransaction recovers the signature and requires it to match the named user. A holder whose account takes real code stops verifying; direct transfers and approvals take no signature.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code) recovers the signature with ecrecover and requires it to equal the user named in the call.
- [A relayed mint](https://etherscan.io/address/0x0267bffd91eb1935dd75d6c359bc5f8b0f9c121c#code) forwards no ETH: with a valid signature it reverts at the price check; direct transfers need none.

## Reviewer notes

### Mechanism

executeMetaTransaction(userAddress, functionSignature, v, r, s) reads the user's nonce, requires verify() — non-zero and equal to ecrecover over the EIP-712 hash — then calls the named function on the contract itself with the user address appended, forwarding no ETH. ContentMixin's msgSender(), which reads the appended address, is never used: nothing overrides _msgSender(), so the relayed frame's caller, per OpenZeppelin's Context, is the collection contract itself. As deployed at this block: a relayed mint fails the price check (it requires ETH with the call; maxFree() is 0), and minting is sold out anyway (111 of 111, the cap a constant); a relayed transfer or approval runs with the contract as the caller, so it passes only if the holder first approved the collection contract itself; relayed owner-only calls fail the owner check. executeMetaTransaction is the only function that takes a signature; no permit, no ERC-1271. Under EIP-8151 ecrecover returns nothing for an account that holds real code, so verify() fails first; an EIP-7702 delegation still recovers. Executed at the block: a relayed mint of 1 with a valid signature reverts 'Function call not successful' (the signature check passed, the inner call did not); the same inner calldata sent directly reverts 'incorrect value sent'; a corrupted one reverts 'Signer and signature do not match'. Not a proxy, not upgradeable; owner() is the constructor's payment sweep target, 0x1944a3c7c7f957e9a00685a83cfcbd4d04c67521.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No other signed path: executeMetaTransaction is the only function that takes a signature; there is no permit and no ERC-1271 anywhere in the code.
- Ruled out: The relayed path completing a useful call: executed checks show a relayed mint reverts because the relay forwards no ETH, and the relayed frame's caller is the contract itself, so transfers, approvals and owner-only calls fail their own checks.
- Ruled out: An ERC-1271 branch for signers with code: none; verify() compares ecrecover's answer with the user named in the call only.
- Ruled out: A way to fix or restart the relay: the tool reads the address as not a proxy and not upgradeable, and the relay code and the supply cap are fixed in it.
- Ruled out: Real use of the signed path: 13 transactions called the contract in the 90 days before the block, but the study's data holds no traced recovery for this address and no replay for the family, so nothing real is known to depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
