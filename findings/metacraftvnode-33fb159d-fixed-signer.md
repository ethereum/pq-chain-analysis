---
id: metacraftvnode-33fb159d-fixed-signer
format: 2
title: MetaCraft node sales stop if the voucher key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the voucher key takes real code, buyers' purchases fail and they can't make it vouch; no function
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  name: MetaCraftVNode
  code: verified
  code_url: https://etherscan.io/address/0x33fb159d24b455273b415ee19b135d30e67e21ec#code
  copies: 2
  family: '0x4a2d80b54c639fd03ea617a4b42c4d3485cc1f47f93e0f6b59f16d8320c6d7ed'
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a sale whose voucher key a function can replace before that key's account takes real code; an EIP-7702
  delegation is safe.
evidence_level: source
checks:
- id: buy
  source: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  file: contracts/MetaCraftVnodeEthTest.sol
  lines:
  - 401
  - 402
  has: bool isVerified = verified(publicKey,challenge, signature);
  says: buyNode requires a signature that verifies against publicKey
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  file: contracts/MetaCraftVnodeEthTest.sol
  line: 525
  has: address recoveredSigner = ethSignedMessageHash.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  file: contracts/MetaCraftVnodeEthTest.sol
  line: 528
  has: return (recoveredSigner == expectedSigner);
  says: the recovered address is only compared with the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  file: contracts/MetaCraftVnodeEthTest.sol
  line: 399
  has: getChallenge(timestamp, nonce, parentAddress, msg.sender)
  says: the voucher is bound to the buyer who sends the call
  for:
  - what
- id: keydecl
  source: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  file: contracts/MetaCraftVnodeEthTest.sol
  line: 47
  has: address public publicKey = address(0xEe8b45a0c599e8E6512297f99687BF5FE3359147);
  says: the key is set at its declaration
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selfcalls
  source: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  file: contracts/MetaCraftVnodeEthTest.sol
  lines:
  - 212
  - 217
  has: if (_type == TransactionType.SetSalesAddress && selector == this.setFeeAddress.selector) return true;
  says: the multisig can only call setOwner, setLockHalt and setFeeAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay
  source: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  file: contracts/MetaCraftVnodeEthTest.sol
  line: 419
  has: ERC20Token.safeTransferFrom(msg.sender, feeAddress, mintPrice);
  says: the buyer pays the price in the sale token
  for:
  - what
- id: token
  call: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  fn: ERC20Token()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the sale token is USDT
  for:
  - what
- id: keyval
  call: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  fn: publicKey()(address)
  is: '0xEe8b45a0c599e8E6512297f99687BF5FE3359147'
  says: the key at the block
  for:
  - evidence-3
- id: keycode
  code: '0xee8b45a0c599e8e6512297f99687bf5fe3359147'
  is: empty
  says: the key's account has no code
  for:
  - evidence-3
- id: keynonce
  nonce: '0xee8b45a0c599e8e6512297f99687bf5fe3359147'
  is: 0
  says: the key's account has sent no transaction
  for:
  - evidence-3
- id: halted
  call: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  fn: halted()(bool)
  is: 'false'
  says: the sale is not halted
  for:
  - evidence-3
- id: minted
  call: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  fn: _tokenIds()(uint256)
  is: '6'
  says: six nodes were sold
  for:
  - evidence-3
- id: held
  call: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  is: '6'
  says: the contract holds the six node NFTs
  for:
  - whose
- id: owner1
  call: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  fn: tokenOwner(uint256)(address)
  args:
  - '1'
  is: '0xd0c06ced3DFaA617c105166BB5cADc317DaaA41B'
  says: node 1 is recorded for its buyer
  for:
  - whose
- id: owner6
  call: '0x33fb159d24b455273b415ee19b135d30e67e21ec'
  fn: tokenOwner(uint256)(address)
  args:
  - '6'
  is: '0x577C6d47D5fDA03D8a1cf67D479EBD57657a6054'
  says: node 6 is recorded for its buyer
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33fb159d, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A node sale whose every purchase needs a voucher from publicKey, an address written where it is declared,
    with no setter. Buyers send the call and cannot make the key vouch: third-party, INFORMATIONAL, since only the
    refused purchase is at stake. The refuter agrees.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyNode requires the voucher to recover to publicKey, set at its declaration; the multisig's three self-calls cannot write it; halted is false at the block"
  claims: "a040b5b198baea7d3e17b36577b0d0bcc78aeac27b07d06cfc52b0fe78c2702f"
related: []
---

## What happens

This contract sells node NFTs for USDT. buyNode accepts a purchase only with a voucher signed by one key fixed in the contract. If that key's account takes real code, every purchase is refused. Buyers send the call and cannot make the key vouch, and no function replaces it.

## Evidence

- [buyNode](https://repo.sourcify.dev/1/0x33fb159d24b455273b415ee19b135d30e67e21ec) reverts unless the voucher's ECDSA signer equals publicKey; the code never asks that account.
- [publicKey](https://repo.sourcify.dev/1/0x33fb159d24b455273b415ee19b135d30e67e21ec) is set where it is declared; the multisig can only change owners, the lock flags and the fee address.
- The [key](https://etherscan.io/address/0xee8b45a0c599e8e6512297f99687bf5fe3359147) has no code and has sent no transaction; the sale is not halted and six nodes were sold.

## Reviewer notes

### Mechanism

buyNode (lines 384-445) builds a challenge from the caller, timestamp, nonce and parent (getChallenge, line 511), and requires verified(publicKey, challenge, signature) (lines 401-402). verified (lines 515-529) prefixes the hash, recovers it with OpenZeppelin ECDSA.recover and compares the result with publicKey. publicKey is a state variable initialised at its declaration (line 47); no function writes it. The only state-changing admin path is the owner-proposed, three-signer multisig that self-calls setOwner, setLockHalt or setFeeAddress, restricted by isValidFunctionSelector (lines 212-217, 268). The contract has no proxy and no upgrade. On success the buyer pays mintPrice in USDT to feeAddress and the NFT is minted to the contract and recorded for the buyer. At the block: not halted, locked (bought NFTs cannot be fetched yet), six NFTs sold and held by the contract for their buyers, key 0xee8b...9147 has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the key: verified (lines 515-529) only compares the recovered address.
- Ruled out: a second mint path: _mint appears only in buyNode (line 421) in the verified source.
- Ruled out: a signature held and acted on before the check: the voucher is checked in the same call that uses it, so this is not a rechecked signature.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all gas.
- Ruled out: notContract (line 540) already refuses callers with code, including EIP-7702-delegated buyers, today; that is not an EIP-8151 effect and is not filed here.
- Ruled out: the token name and symbol are 'testv' and the source file is named MetaCraftVnodeEthTest.sol; it is still a live sale with six buyers, so it is filed like any other.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
