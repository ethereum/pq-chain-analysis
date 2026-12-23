---
id: tokenconversionmanager-89e6943c-rotate-signer-before-migrating
format: 2
title: 'TokenConversionManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The stored authorizer signs conversions; the owner can set a new key and rotate it before its account takes real code.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee"
  name: "TokenConversionManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2f17d7cc940124f539952641360b92f003c96079"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new authorizer with updateAuthorizer, and replace that key before its account takes real code.
evidence_level: source
checks:
- id: in-recover
  source: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  file: contracts/TokenConversionManager.sol
  lines:
  - 125
  - 126
  has: 'address signAddress = ecrecover(message, v, r, s); require(signAddress == conversionAuthorizer, "Invalid request or signature");'
  says: "conversionIn recovers the voucher signer with ecrecover and requires conversionAuthorizer"
  for:
  - what
  - evidence-1
  - justification
- id: out-recover
  source: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  file: contracts/TokenConversionManager.sol
  lines:
  - 95
  - 96
  has: 'address signAddress = ecrecover(message, v, r, s); require(signAddress == conversionAuthorizer, "Invalid request or signature");'
  says: "conversionOut recovers the voucher signer with ecrecover and requires conversionAuthorizer"
  for:
  - what
  - justification
- id: prefixed
  source: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  file: contracts/TokenConversionManager.sol
  line: 150
  has: 'Ethereum Signed Message'
  says: "the signed message is prefixed as an Ethereum signed message"
  for:
  - what
- id: in-mint
  source: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  file: contracts/TokenConversionManager.sol
  line: 138
  has: '(bool success, ) = address(token).call(abi.encodeWithSelector(MINT_SELECTOR, to, amount));'
  says: "conversionIn mints the conversion token to the recipient named in the call"
  for:
  - what
  - evidence-1
- id: in-supply
  source: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  file: contracts/TokenConversionManager.sol
  line: 133
  has: 'require(token.totalSupply().add(amount) <= maxSupply, "Invalid Amount");'
  says: "conversionIn stops at the supply cap"
  for:
  - what
- id: out-burn
  source: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  file: contracts/TokenConversionManager.sol
  line: 103
  has: 'token.burnFrom(msg.sender, amount);'
  says: "conversionOut burns the caller's tokens"
  for:
  - what
- id: setter
  source: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  file: contracts/TokenConversionManager.sol
  lines:
  - 53
  - 58
  has: 'function updateAuthorizer(address newAuthorizer) external onlyOwner { require(newAuthorizer != address(0), "Invalid operator address"); conversionAuthorizer = newAuthorizer;'
  says: "updateAuthorizer is onlyOwner and replaces the stored authorizer"
  for:
  - what
  - evidence-3
  - justification
  - action
- id: onlyowner
  source: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'modifier onlyOwner() { require(_owner == _msgSender(), "Ownable: caller is not the owner"); _; }'
  says: "onlyOwner requires the caller to be the stored owner"
  for:
  - justification
  - action
- id: owner
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  fn: owner()(address)
  is: '0x2f17d7cc940124f539952641360b92f003c96079'
  says: "the owner is the Safe 0x2f17d7cc"
  for:
  - what
  - evidence-2
  - action
- id: authorizer
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  fn: conversionAuthorizer()(address)
  is: '0x2f17d7cc940124f539952641360b92f003c96079'
  says: "the conversion authorizer is the same Safe"
  for:
  - what
  - evidence-2
- id: authorizer-code
  code: '0x2f17d7cc940124f539952641360b92f003c96079'
  is: contract
  says: "the authorizer address has contract code, so it cannot produce an ECDSA signature"
  for:
  - what
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x2f17d7cc940124f539952641360b92f003c96079'
  fn: getThreshold()(uint256)
  is: '2'
  says: "the owner Safe needs 2 of its 3 owners to execute a transaction"
  for:
  - evidence-2
  - action
  - notes
- id: safe-owners
  call: '0x2f17d7cc940124f539952641360b92f003c96079'
  fn: getOwners()(address[])
  is:
  - '0x221b9298fecf730c54b583a952ac729d5fd03309'
  - '0x0e9a73340e121c1b23c7714494ad8664fae1a4b9'
  - '0xd49328fed7c353befcf6c7d0eb35b9b1d9332e15'
  says: "the Safe owners are three addresses"
  for:
  - evidence-2
  - notes
- id: safe-nonce
  call: '0x2f17d7cc940124f539952641360b92f003c96079'
  fn: nonce()(uint256)
  is: '7'
  says: "the Safe has executed 7 transactions"
  for:
  - evidence-2
  - notes
- id: authorizer-tx
  tx: '0x58985e814646aeb126c3fce5d43653e0650ba39049e80d1a87c96a31f1046334'
  to: '0x2f17d7cc940124f539952641360b92f003c96079'
  ok: true
  says: "the owner Safe executed a transaction at block 26,105,587"
  for:
  - evidence-3
  - notes
- id: authorizer-log
  logs: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  topic: '0x08f53e6a9fbc3949bc0b9266bbe1927f0b282a34d92876ccbe188c24d17c6cbb'
  from: 26105580
  to: 26105600
  count: 1
  has: '0000000000000000000000002f17d7cc940124f539952641360b92f003c96079'
  says: "the Safe set itself as conversion authorizer at block 26,105,587"
  for:
  - evidence-3
  - notes
- id: owner-sets
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  data: '0xe0a665780000000000000000000000001111111111111111111111111111111111111122'
  from: '0x2f17d7cc940124f539952641360b92f003c96079'
  is: 0x
  says: the owner Safe can set a new authorizer by a direct call
  for:
  - evidence-3
  - justification
  - action
  - notes
- id: other-sets
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  data: '0xe0a665780000000000000000000000001111111111111111111111111111111111111122'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can
  for:
  - notes
- id: token
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  fn: token()(address)
  is: '0xa1f410f13b6007fca76833ee7eb58478d47bc5ef'
  says: the token it converts
  for:
  - what
  - notes
- id: token-symbol
  call: '0xa1f410f13b6007fca76833ee7eb58478d47bc5ef'
  fn: symbol()(string)
  is: RJV
  says: that token is RJV
  for:
  - what
  - notes
- id: minter
  call: '0xa1f410f13b6007fca76833ee7eb58478d47bc5ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  is: true
  says: the manager holds the minter role on RJV
  for:
  - what
  - notes
- id: min-amount
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  fn: perTxnMinAmount()(uint256)
  is: '500000000'
  says: 'the smallest conversion is 500 RJV'
  for:
  - notes
- id: max-amount
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  fn: perTxnMaxAmount()(uint256)
  is: '500000000000'
  says: 'the largest conversion is 500,000 RJV'
  for:
  - notes
- id: real-conversion
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  data: '0x6a02fcc400000000000000000000000065a8f07bd9a8598e1b5b6c0a88f4779dbc07767500000000000000000000000000000000000000000000000000000044230a1f893965376565336166353031633461663939626665303862393337326164636234000000000000000000000000000000000000000000000000000000000000001cbdde42d1f3a699889580c2aadcf7ca8370def58a4a5b5e93e6580102b621606909231689c22f0282bc448b7a60a390a709cbeb09fe3ed832cd6795fa31fec771'
  at: 26003914
  from: '0x65a8f07bd9a8598e1b5b6c0a88f4779dbc077675'
  is: 0x
  says: a real conversion passes one block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: changed-conversion
  call: '0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee'
  data: '0x6a02fcc400000000000000000000000065a8f07bd9a8598e1b5b6c0a88f4779dbc07767500000000000000000000000000000000000000000000000000000044230a1f893965376565336166353031633461663939626665303862393337326164636234000000000000000000000000000000000000000000000000000000000000001cbdde42d1f3a699889580c2aadcf7ca8370def58a4a5b5e93e6580102b621606909230689c22f0282bc448b7a60a390a709cbeb09fe3ed832cd6795fa31fec771'
  at: 26003914
  from: '0x65a8f07bd9a8598e1b5b6c0a88f4779dbc077675'
  reverts: true
  says: 'with one digit of the authorizer''s signature changed it is refused'
  for:
  - what
  - evidence-1
  - justification
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a34b-9375-727a-83da-89f3f105e675, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source requires the stored authorizer's ecrecover and the owner Safe can replace it by a direct call, so the path is dormant and the migration notice holds."
  claims: "d4a0fbb33618afff8287e889c1477eea2644df6349cac16a16f6605080f07b87"
related:
- tokenconversionmanager-69857350-rotate-signer-before-migrating
- tokenconversionmanager-0e91cca2-rotate-signer-before-migrating
---

## What happens

TokenConversionManager mints or burns RJV on a signature from its stored authorizer. The authorizer is the owner Safe, a contract that cannot sign, so conversions are closed today. The owner Safe can set a new key with updateAuthorizer; that key stops counting once its account takes real code.

## Evidence

- A [real conversion](https://etherscan.io/tx/0xc5cd0c8c4b94050b96308ea62016566d6a330780c87a85cfcb9b38909f941c4a) passes one block earlier; with one digit of the authorizer's signature changed it is refused.
- [Owner and authorizer](https://etherscan.io/address/0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee#readContract) both read the Safe 0x2F17d7CC…, which has code and cannot sign.
- [updateAuthorizer](https://etherscan.io/address/0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee#code) is onlyOwner; the owner Safe called it at block 26,105,587.

## Reviewer notes

### Mechanism

The runtime code is byte for byte that of tokenconversionmanager-69857350, which has the same owner and authorizer and converts another token. conversionOut (line 84) and conversionIn (line 114) recover a signature over the kind, the amount, the caller, a conversion id and the contract with ecrecover, and require the stored conversionAuthorizer (lines 96, 126). conversionOut burns the caller's RJV; conversionIn mints it. There is no ERC-1271 branch. updateAuthorizer (line 53) is onlyOwner.

At the block the owner and the authorizer are the Safe 0x2f17d7cc (2 of 3, live), which cannot produce an ECDSA signature, so both signed paths revert today. The Safe can set a plain key again: dormant, not closed. Users called the two functions in 562 transactions, the last in block 26,003,915. The users send the signed call and cannot make the authorizer vouch; the owner replaces the authorizer by a plain call, so the amended EIP-8151 covers this.

### Checks

- eth_getCode at block 26,660,000: 7,075 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x2f17d7cc940124f539952641360b92f003c96079
- Sourcify for 0x89e6943ce8cc550e3ab91217d1feacf4d665d1ee: verified, name TokenConversionManager
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The count is from Xatu's traces of calls to this address: 360 of conversionOut (0x9f23c9e2) and 202 of conversionIn (0x6a02fcc4).
- Ruled out: another mint or burn path: only the two signed functions reach the token.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4844: filed as a copy in use of tokenconversionmanager-69857350.
- 2026-12-23: #4855: confirmed; the owner Safe can replace the authorizer by a plain call, so the path is dormant and the amended EIP-8151 covers it.
