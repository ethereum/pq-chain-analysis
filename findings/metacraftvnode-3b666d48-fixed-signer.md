---
id: metacraftvnode-3b666d48-fixed-signer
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
  address: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  name: MetaCraftVNode
  code: verified
  code_url: https://etherscan.io/address/0x3b666d48c3f02bfa59a196f8ee2fc28506781220#code
  copies: 2
  family: '0x4a2d80b54c639fd03ea617a4b42c4d3485cc1f47f93e0f6b59f16d8320c6d7ed'
  upgradeable: 'no'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: third-party
action: Deploy a sale whose voucher key a function can replace before that key's account takes real code; an EIP-7702
  delegation is safe.
evidence_level: source
checks:
- id: buy
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  lines:
  - 3113
  - 3114
  has: bool isVerified = verified(publicKey,challenge, signature);
  says: buyNode requires a signature that verifies against publicKey
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 3237
  has: address recoveredSigner = ethSignedMessageHash.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 3240
  has: return (recoveredSigner == expectedSigner);
  says: the recovered address is only compared with the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 3111
  has: getChallenge(timestamp, nonce, parentAddress, msg.sender)
  says: the voucher is bound to the buyer who sends the call
  for:
  - what
- id: keydecl
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 2759
  has: address public publicKey = address(0xEe8b45a0c599e8E6512297f99687BF5FE3359147);
  says: the key is set at its declaration
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selfcalls
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  lines:
  - 2928
  - 2933
  has: if (_type == TransactionType.SetSalesAddress && selector == this.setFeeAddress.selector) return true;
  says: the multisig can only call setOwner, setLockHalt and setFeeAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay
  source: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  file: MetaCraftVNode.sol
  line: 3131
  has: ERC20Token.safeTransferFrom(msg.sender, feeAddress, mintPrice);
  says: the buyer pays the price in the sale token
  for:
  - what
- id: token
  call: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  fn: ERC20Token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the sale token is USDT
  for:
  - what
- id: open
  call: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  fn: halted()(bool)
  is: false
  says: the sale is not halted
  for:
  - evidence-3
  - what
- id: unsold
  call: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  fn: _tokenIds()(uint256)
  is: 0
  says: no node has been sold here
  for:
  - evidence-3
- id: refused
  call: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  data: '0xdbca9b530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000410743d99e0636e58ae6f046ea78002fc27f909beb0624924240dda4c5b8fdbd750e56e1b68de7b48f2c57360be0b59a5c854d06ef9739bf0dfa5109a0f1830bbb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc2c740f2b0244d1226612631f1bf0d82dcf60341'
  reverts_with: Verify Error!
  says: today a buyer's voucher from any other key is refused
  for:
  - what
  - evidence-1
  - notes
- id: standin
  call: '0x3b666d48c3f02bfa59a196f8ee2fc28506781220'
  data: '0xdbca9b530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000410743d99e0636e58ae6f046ea78002fc27f909beb0624924240dda4c5b8fdbd750e56e1b68de7b48f2c57360be0b59a5c854d06ef9739bf0dfa5109a0f1830bbb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc2c740f2b0244d1226612631f1bf0d82dcf60341'
  override:
    '0x3b666d48c3f02bfa59a196f8ee2fc28506781220':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000e': '0x00000000000000000000000018edbccba740fe48bc14c3deb8dade22f6f5d9ba'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0xeeca05979d32641aa278a296da662125f1cce7ff8e7fa84540a649b7211379f6': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
        '0xa9bdf3b88b28b4fb588709bfe2b71f561d667668241c9538afc16e170df30966': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a stand-in voucher key, and USDT given to the buyer, the same purchase returns node 1
  for:
  - what
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every purchase needs a voucher from one key written at its declaration with no setter; buyers can't make it vouch; the sale here is open and unsold"
  claims: "54566c3aa6de17dc396b4ed8536c3e247e969dd274f264d001deab6062b64587"
related:
- metacraftvnode-33fb159d-fixed-signer
---

## What happens

This contract sells node NFTs for USDT. buyNode accepts a purchase only with a voucher signed by one key fixed in the contract. If that key's account takes real code, every purchase is refused. Buyers send the call and cannot make the key vouch, and no function replaces it.

## Evidence

- [buyNode](https://repo.sourcify.dev/1/0x3b666d48c3f02bfa59a196f8ee2fc28506781220) reverts unless the voucher's ECDSA signer equals publicKey; the code never asks that account.
- [publicKey](https://repo.sourcify.dev/1/0x3b666d48c3f02bfa59a196f8ee2fc28506781220) is set where it is declared; the multisig can only change owners, the lock flags and the fee address.
- [The sale](https://etherscan.io/address/0x3b666d48c3f02bfa59a196f8ee2fc28506781220) is not halted and has sold no node yet.

## Reviewer notes

### Mechanism

buyNode (from line 3096) builds a challenge from the caller, timestamp, nonce and parent, and requires verified(publicKey, challenge, signature) (lines 3111-3114). verified prefixes the hash, recovers it with OpenZeppelin ECDSA and compares the result with publicKey (lines 3237-3240). publicKey is written once, at its declaration (line 2759, storage slot 14). The multisig's calls to the contract itself are limited to setOwner, setLockHalt and setFeeAddress (lines 2924-2930), and there is no proxy. The buyer pays the price in USDT to feeAddress, and the contract mints the node to itself and records the buyer.

The same runtime code runs at 0x33fb159d24b455273b415ee19b135d30e67e21ec (metacraftvnode-33fb159d-fixed-signer), where the same team's key signed six sales.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The purchase was run at that block: a voucher from a throwaway key is refused with "Verify Error!". With that key written to slot 14, and USDT and its approval written for the buyer, the same call returns node 1.
- Use: the explorer lists one transaction, the deployment in block 19,983,955 (2024-05-30). The sale is open, so it is filed like any other contract; the node's token name is testNode.
- Ruled out: another way to mint: _mint is called only in buyNode (line 3133).
- Ruled out: an effect of EIP-8151 on the buyer's own account: notContract already refuses a caller with code today.

### History

- 2026-12-27: first written by tools/copies.py from the card of the other address with this code (#5761).
- 2026-12-27: read at this address and confirmed: the sale is open and unsold, and the purchase was run with and without the voucher. It is now a card of its own.
