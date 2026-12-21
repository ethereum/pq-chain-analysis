---
id: donate-000000c6-rotate-signer-before-migrating
format: 2
title: Donations stop if the signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000c6a7c2141afc9c084eb1162972f4c25949'
  name: Donate
  project: justicedao
  code: verified
  code_url: https://etherscan.io/address/0x385229569783b66f72f371d1378c574498e65f3c#code
  proxy_of: '0x385229569783b66f72f371d1378c574498e65f3c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4986d7bee120df657fca29cc11bf0b04836118a2'
value:
  usd: 1177
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x385229569783b66f72f371d1378c574498e65f3c'
  file: src/Donate.sol
  lines:
  - 120
  - 123
  has: ECDSA.recover(_getMessageHash(_token, _amount, recipient), _signature) == signer
  says: donate recovers the signature with ECDSA and requires it to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x385229569783b66f72f371d1378c574498e65f3c'
  file: src/Donate.sol
  line: 125
  has: _token.universalTransferFrom(msg.sender, recipient, _amount);
  says: the donation is passed from the donor to the registered recipient
  for:
  - what
- id: setsigner
  source: '0x385229569783b66f72f371d1378c574498e65f3c'
  file: src/Donate.sol
  lines:
  - 195
  - 197
  has: function setSigner(address _signer) external override onlyOwner
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x385229569783b66f72f371d1378c574498e65f3c'
  file: src/Donate.sol
  lines:
  - 226
  - 228
  has: function _transfer(IERC20 _token, address _to, uint256 _amount) private onlyOwner
  says: withdraw and refund move funds out only for the owner
  for:
  - whose
- id: sendvalue
  source: '0x385229569783b66f72f371d1378c574498e65f3c'
  file: src/dependencies/openzeppelin/contracts/Address.sol
  line: 63
  has: '(bool success, ) = recipient.call{ value: amount }('''');'
  says: ETH is sent with a full-gas call, not a 2,300-gas transfer
  for:
  - notes
- id: team
  source: '0x385229569783b66f72f371d1378c574498e65f3c'
  file: src/Donate.sol
  line: 16
  has: '@author JusticeDAO'
  says: the verified source names JusticeDAO as its author
  for:
  - project
  - what
- id: noerc1271
  selector: '0x385229569783b66f72f371d1378c574498e65f3c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: signer
  call: '0x000000c6a7c2141afc9c084eb1162972f4c25949'
  fn: signer()(address)
  is: '0x111111f657d61c800b6be4cd3b30c185ef066c8f'
  says: the stored signer key
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x111111f657d61c800b6be4cd3b30c185ef066c8f'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: recipient
  call: '0x000000c6a7c2141afc9c084eb1162972f4c25949'
  fn: recipients(bytes32)(address)
  args:
  - '0x229c104807d054a8336124920fa6027c84a7b3a8fa93359a3eeb04acff5f6ccf'
  is: '0x92644d64b2287fafee9a618adfe428ceb272cc8e'
  says: a recipient is registered, so the signed path is open
  for:
  - what
- id: owner
  call: '0x000000c6a7c2141afc9c084eb1162972f4c25949'
  fn: owner()(address)
  is: '0x53baae08fec5cdfc10d973c7133db80fffc028b0'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x53baae08fec5cdfc10d973c7133db80fffc028b0'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two owner signatures
  for:
  - evidence-2
  - justification
- id: safenonce
  call: '0x53baae08fec5cdfc10d973c7133db80fffc028b0'
  fn: nonce()(uint256)
  is: '1'
  says: the owner Safe has executed a transaction
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x000000c6a7c2141afc9c084eb1162972f4c25949'
  is: '500000000000000000'
  says: the contract holds 0.5 ETH
  for:
  - whose
- id: donationtx
  tx: '0xa5098c2e0875d88fca10e187c94ac9af95c3bfad6e79c69d16bf01efe7a8498d'
  to: '0x000000c6a7c2141afc9c084eb1162972f4c25949'
  ok: true
  says: a donor sent a 0.5 ETH donation to the contract
  for:
  - whose
- id: donationlog
  logs: '0x000000c6a7c2141afc9c084eb1162972f4c25949'
  topic: '0x597440e65d8cdea1298e19df50e115bda25508180452d87a7f4f99195fb843a4'
  from: 18031541
  to: 18031541
  has: 06f05b59d3b20000
  says: that transaction logged a Donation of 0.5 ETH
  for:
  - whose
- id: signedok
  tx: '0xa62d5f086614b2dfd75ff636b363c6d4b610d35246124e717e922402bba9448a'
  to: '0x000000c6a7c2141afc9c084eb1162972f4c25949'
  ok: true
  says: a signed donate call succeeded under the current implementation
  for:
  - notes
- id: adminowner
  call: '0x4986d7bee120df657fca29cc11bf0b04836118a2'
  fn: owner()(address)
  is: '0xdde03837e2291bd72c7a739bc632940b551a9bc4'
  says: the ProxyAdmin that can upgrade the proxy is owned by this account
  for:
  - notes
- id: adminnonce
  nonce: '0xdde03837e2291bd72c7a739bc632940b551a9bc4'
  is: 50
  says: the upgrade key has sent 50 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-000000c6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Donate EIP-1967 proxy (added for removed implementation 0x3688738f; now runs 0x38522956): donate
    needs an ECDSA signature from the stored signer (no ERC-1271 path); the owner, a 2-of-5 Safe, replaces it with
    setSigner. Live. Holds 0.5 ETH, 75 USDC and 200 DAI from past donations (operator''s); only the owner moves
    them, with full-gas calls. Project justicedao from @author in verified source. Re-rated LOW to INFORMATIONAL
    (migration notice). The refuter agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: donate ECDSA vs stored signer, forwarded to recipient, owner Safe setSigner; project from verified @author. PQ-17 INFORMATIONAL fits."
  claims: "a059e088a167225d8ce4fc76c62ae05546a307b18186e70e9db05a91344fd30f"
related: []
---

## What happens

JusticeDAO's Donate contract accepts a donation only with a signature from its stored signer key, then passes it to a registered recipient. If the signer's account takes real code, every donation fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [donate](https://etherscan.io/address/0x385229569783b66f72f371d1378c574498e65f3c#code) recovers the signature with ECDSA and requires the stored signer, with no ERC-1271 path.
- [setSigner](https://etherscan.io/address/0x385229569783b66f72f371d1378c574498e65f3c#code) lets the owner, a Safe that needs two of five owners, replace the signer key.

## Reviewer notes

### Mechanism

The proxy delegates to Donate. donate (Donate.sol 111-127) looks up the recipient registered under a name, recovers the signature over (sender, token, amount, recipient) with OpenZeppelin ECDSA.recover (65-byte or 64-byte signatures only, lines 120-123) and requires it to equal the stored signer, then forwards the tokens or ETH straight to the recipient (UniversalERC20 lines 36-46). The signer at the block is an account with no code that has sent no transaction; it signed a donation that succeeded at block 18,228,057. setSigner (195-197) is onlyOwner; the owner is a Safe 1.3.0 with threshold 2 of 5 owners, which has executed a transaction (nonce 1). Guards on the signed path at the block: a registered recipient (one name read), the stored signer; no pause or window exists, so the path is live. ETH leaves only through withdraw or refund, both onlyOwner via _transfer (226-229), which send with a full-gas call (Address.sendValue line 63), not a 2,300-gas transfer, and need no signature. The 0.5 ETH held arrived as a donation of 0.5 ETH at block 18,031,541 under the earlier implementation 0x3688738f, which kept it in the contract; the donor has no path to take it back. The proxy's admin is a ProxyAdmin owned by an account with no code that has sent 50 transactions, so the code can be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: Donate has no isValidSignature call and the selector is absent from the implementation's code.
- Ruled out: a 2,300-gas exit: withdraw and refund send ETH with a full-gas call, and need the owner, not the signature.
- Ruled out: a fault in withdraw and refund, which carry no modifier: both go through _transfer, which is onlyOwner.
- Ruled out: a rated issue: nothing fails under the change unless the signer key's account moves to real code; the donate call forwards all gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
