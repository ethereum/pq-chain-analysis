---
id: transfer-b84739d6-fixed-signer
format: 2
title: Voucher minting stops if Transfer's fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Vouchers must recover to the fixed signer; if that account takes real code, every voucher function
  reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  name: Transfer
  code: verified
  code_url: https://etherscan.io/address/0xb84739d62962a43a388d7ee049d04e93aebf348e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new contract with a new signer, before the signer
  migrates.
evidence_level: source
checks:
- id: signer-slot
  storage: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  slot: '0x0'
  is: '0x0000000000000000000000006230dc1a50476460b06bb1b8cc215d1a7b19d31f'
  says: storage slot 0 holds the fixed signer 0x6230dc1a
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x6230dc1a50476460b06bb1b8cc215d1a7b19d31f'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: signer-var
  source: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  file: transfer.sol
  line: 34
  has: address signer = 0x6230dC1A50476460B06BB1B8Cc215D1a7b19d31F;
  says: signer is set at deployment
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  file: transfer.sol
  line: 45
  has: toEthSignedMessageHash().recover(signature) == _signer
  says: verify recovers the voucher with ECDSA and compares it with the signer
  for:
  - evidence-1
  - justification
  - what
- id: safemint
  source: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  file: transfer.sol
  line: 56
  has: require(verify(erc20,erc721,buyer,recipients,amounts,tokenId,signer,signature), "wrong signer");
  says: safemint requires a valid signer voucher
  for:
  - evidence-1
  - justification
  - what
- id: safetransferfrom
  source: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  file: transfer.sol
  line: 71
  has: require(verify(erc20,erc721,buyer,recipients,amounts,tokenId,signer,signature), "wrong signer");
  says: safetransferfrom requires a valid signer voucher
  for:
  - what
- id: batch-mint
  source: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  file: transfer.sol
  line: 87
  has: require(verify(erc20,erc721,buyer,recipients,amounts,tokenId,signer,signature), "wrong signer");
  says: batchTransferWithSafeMint requires a valid signer voucher
  for:
  - what
- id: batch-transfer
  source: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  file: transfer.sol
  line: 106
  has: require(verify(erc20,erc721,buyer,recipients,amounts,tokenId,signer,signature), "wrong signer");
  says: batchTransferWithSafeTransferFrom requires a valid signer voucher
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-2
- id: no-setter
  selector: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - evidence-2
  - upgradeable
- id: no-upgrade2
  selector: '0xb84739d62962a43a388d7ee049d04e93aebf348e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - upgradeable
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b84739d6, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified Transfer 0xb84739d6, not a proxy and not upgradeable. Slot 0 holds the fixed signer 0x6230dc1a,
    set at declaration (transfer.sol line 34) and written by no function (setSigner absent). verify (line 45) hashes
    erc20, erc721, buyer, recipients[0..1], amounts[0..1] and tokenId with toEthSignedMessageHash().recover(signature)
    and compares the result with _signer; all four public entry points (safemint 56, safetransferfrom 71, batchTransferWithSafeMint
    87, batchTransferWithSafeTransferFrom 106) pass signer and require verify. No ERC-1271 selector. The signer
    is an EOA with nonce 0 and no code; the contract holds 0 ETH and has no owner or upgrade path. PQ-17 INFORMATIONAL
    migration notice, unfixed: third-party: users submit vouchers, the signer is a fixed third-party key, and users
    cannot make it vouch. Impact liveness: all voucher functions stop. Refuter r-b84739d6 agreed with no objection;
    no correction. Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm signer 0x6230dc1a at slot 0, ECDSA-only voucher checks in all four functions, no setter or ERC-1271; PQ-17 unfixed third-party fits."
  claims: "584ce5e6dde014ac273b21f9aa5258ea84850b635de188656db06bdaff1389d2"
related: []
---

## What happens

Transfer accepts mint and transfer vouchers only when the recovered signer equals the fixed address 0x6230dc1a in slot 0, set at deployment. If that signer takes real code, ECDSA recovery returns nothing and all four voucher functions revert; users submit vouchers and cannot make the signer vouch.

## Evidence

- [transfer.sol](https://etherscan.io/address/0xb84739d62962a43a388d7ee049d04e93aebf348e#code) sets signer 0x6230dc1a in slot 0 and recovers vouchers with ECDSA against it in all four entry points.
- [The contract](https://etherscan.io/address/0xb84739d62962a43a388d7ee049d04e93aebf348e#code) holds no funds, is not upgradeable, and has no setter for signer or ERC-1271 path.

## Reviewer notes

### Mechanism

transfer.sol declares `address signer = 0x6230dC1A50476460B06BB1B8Cc215D1a7b19d31F` (line 34), stored at slot 0 at deployment; no function assigns signer and no setter selector exists. verify (45) hashes erc20, erc721, buyer, recipients[0], recipients[1], amounts[0], amounts[1] and tokenId with toEthSignedMessageHash().recover(signature) and compares the result with _signer. All four public entry points (safemint 47, safetransferfrom 62, batchTransferWithSafeMint 78, batchTransferWithSafeTransferFrom 97) pass signer and require verify to hold. The contract has no ERC-1271 selector, is not a proxy, holds 0 ETH, and the signer 0x6230dc1a is an EOA with nonce 0 and no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source calls ECDSA.recover directly and no isValidSignature selector exists.
- Ruled out: A signer setter: signer is initialized at line 34 and no function writes it; setSigner(address) is absent.
- Ruled out: A direct unsigned path: every public function requires verify against signer.
- Ruled out: Locked funds: the contract holds no ETH or tokens and no function releases value from it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
