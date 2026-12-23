---
id: nativerouter-91398728-rotate-signer-before-migrating
format: 2
title: Native router swaps fail once its fee signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Swaps stop when the fee signer's account takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9139872806ce414f4a563c07f7edeab984a9db75'
  name: NativeRouter
  code: verified
  code_url: https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code
  proxy_of: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  copies: 2
  family: 2714fd8a9a80df0ebeaa68043b85c868
  upgradeable: 'yes'
  admin: '0x3765a689117961ac38a7257234c59dac55d29e72'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setWidgetFeeSigner to replace the fee signer with a key whose account has no code before that signer's
  account takes real code.
evidence_level: source
checks:
- id: wfs-cmp
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: contracts/NativeRouter.sol
  line: 237
  has: require(widgetFeeData.signer == widgetFeeSigner, "Signer is invalid");
  says: the widget-fee signer in the call must equal the stored widgetFeeSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wfs-rec
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: contracts/NativeRouter.sol
  lines:
  - 240
  - 241
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature); return widgetFeeData.signer == recoveredSigner;
  says: the signature is recovered with ECDSA and must recover to that signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: single-check
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: contracts/NativeRouter.sol
  lines:
  - 82
  - 85
  has: verifyWidgetFeeSignature(params.widgetFee, params.widgetFeeSignature), "widget fee signature is invalid"
  says: exactInputSingle requires a valid widget-fee signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: input-check
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: contracts/NativeRouter.sol
  lines:
  - 130
  - 133
  has: verifyWidgetFeeSignature(params.widgetFee, params.widgetFeeSignature), "widget fee signature is invalid"
  says: exactInput requires a valid widget-fee signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: recovery calls ecrecover and treats an empty recovery as invalid
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-throw
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid recovery reverts with ECDSA: invalid signature'
  for:
  - action
  - justification
  - what
- id: ecdsa-recover
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 88
  - 92
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered;
  says: recover calls tryRecover and then throws the recovery error
  for:
  - what
- id: set-fn
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: contracts/NativeRouter.sol
  line: 189
  has: function setWidgetFeeSigner(address _widgetFeeSigner) public onlyOwner {
  says: setWidgetFeeSigner replaces the stored signer and is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-write
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: contracts/NativeRouter.sol
  line: 194
  has: widgetFeeSigner = _widgetFeeSigner;
  says: setWidgetFeeSigner writes the stored widgetFeeSigner
  for:
  - action
  - evidence-2
  - what
- id: only-owner
  source: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 55
  - 56
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9139872806ce414f4a563c07f7edeab984a9db75'
  fn: widgetFeeSigner()(address)
  is: '0xB863aD417c08A4aB95220C9d1833Eac7a9B50592'
  says: the stored widgetFeeSigner is set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb863ad417c08a4ab95220c9d1833eac7a9b50592'
  is: empty
  says: the stored signer account holds no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x9139872806ce414f4a563c07f7edeab984a9db75'
  fn: owner()(address)
  is: '0x3765a689117961ac38a7257234c59dac55d29e72'
  says: owner() is a live non-zero account at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x3765a689117961ac38a7257234c59dac55d29e72'
  is: empty
  says: the owner account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x3765a689117961ac38a7257234c59dac55d29e72'
  min: 1
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code-proxy
  code: '0x9139872806ce414f4a563c07f7edeab984a9db75'
  is: contract
  bytes: 680
  says: this address holds the 680-byte proxy code
  for:
  - evidence-3
- id: impl-slot
  storage: '0x9139872806ce414f4a563c07f7edeab984a9db75'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000095d90e8e8a05f4125e84018b685e95484fab8152'
  says: the EIP-1967 implementation slot points to NativeRouter
  for:
  - evidence-3
- id: getimpl
  call: '0x9139872806ce414f4a563c07f7edeab984a9db75'
  fn: getImplementation()(address)
  is: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  says: getImplementation() returns the NativeRouter implementation
  for:
  - notes
- id: impl-code
  code: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  is: contract
  bytes: 15339
  says: the implementation holds the 15,339-byte NativeRouter code
  for:
  - notes
- id: factory
  call: '0x9139872806ce414f4a563c07f7edeab984a9db75'
  fn: factory()(address)
  is: '0x227843EcF024ff13D3D986c226200285C2A9C468'
  says: factory is set, so the proxy is initialized
  for:
  - notes
- id: weth
  call: '0x9139872806ce414f4a563c07f7edeab984a9db75'
  fn: WETH9()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: WETH9 is set, so the proxy is initialized
  for:
  - notes
- id: no-1271
  bytecode: '0x95d90e8e8a05f4125e84018b685e95484fab8152'
  has: 1626ba7e
  absent: true
  says: the implementation runtime code has no ERC-1271 selector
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
- who: r-91398728-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NativeRouter proxy 0x91398728 (EIP-1967, implementation 0x95d90e8e8a05f4125e84018b685e95484fab8152,
    upgradeable yes, admin/owner 0x3765a689117961ac38a7257234c59dac55d29e72): exactInputSingle (NativeRouter.sol
    82-85) and exactInput (130-133) require verifyWidgetFeeSignature (233-242), which requires widgetFeeData.signer
    == widgetFeeSigner (237) and ECDSAUpgradeable.recover(digest, signature) == that signer (240-241); ECDSAUpgradeable
    treats address(0) as InvalidSignature (152-155, 27). setWidgetFeeSigner (189-196, onlyOwner OwnableUpgradeable
    56) replaces the stored signer. At the block widgetFeeSigner() is 0xB863aD417c08A4aB95220C9d1833Eac7a9B50592
    (no code, nonce 0, presumed live) and owner() is 0x3765a689117961ac38a7257234c59dac55d29e72 (no code, nonce
    13); the proxy is initialized (factory, WETH9, signer set) and holds 0 ETH. PQ-17 INFORMATIONAL migration notice:
    the widget-fee signer rotates via setWidgetFeeSigner before its account takes real code; a 7702 delegation still
    works. No ERC-1271 selector in the implementation; no fixed gas amount; no replay. Refuter agreed; card check
    accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the EIP-1967 proxy at this address runs NativeRouter (implementation 0x95d90e8e...); exactInputSingle (NativeRouter.sol 82-85) and exactInput (130-133) require verifyWidgetFeeSignature (233-242), which requires widgetFeeData.signer == widgetFeeSigner (237) and ECDSAUpgradeable.recover == that signer (240-241), with address(0) treated as invalid. setWidgetFeeSigner (189-196) is onlyOwner behind owner 0x3765a689... (no code, live); widgetFeeSigner is 0xB863aD41... (no code). No ERC-1271 selector in the implementation code. Pattern PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "ace54658a6ca35c0b76074d3f53fe26119237550cc719db837f8dbd2699041a4"
related: []
---

## What happens

Native router swaps require a widget-fee signature recovered by ECDSA to its stored fee signer. The owner can replace the signer with setWidgetFeeSigner; the owner account has no code and has sent transactions. If the signer's account takes real code, recovery fails and swaps revert until replaced.

## Evidence

- [verifyWidgetFeeSignature](https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code) requires the stored signer and recovers with ECDSA; both swap functions require it.
- [setWidgetFeeSigner](https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code) is owner-only and replaces the signer; the owner account has no code and has sent transactions.
- [The proxy](https://etherscan.io/address/0x9139872806ce414f4a563c07f7edeab984a9db75#code) is initialized and runs NativeRouter; the stored fee signer account holds no code at the block.

## Reviewer notes

### Mechanism

NativeRouter runs behind the EIP-1967 proxy at this address: the EIP-1967 implementation slot holds 0x95d90e8e8a05f4125e84018b685e95484fab8152. exactInputSingle (NativeRouter.sol lines 82-85) and exactInput (lines 130-133) call verifyWidgetFeeSignature (lines 233-242), which requires widgetFeeData.signer == widgetFeeSigner (line 237), builds the EIP-712 digest and recovers it with ECDSAUpgradeable.recover(digest, signature) (line 240), returning widgetFeeData.signer == recoveredSigner (line 241). The library calls ecrecover (ECDSAUpgradeable.sol line 152) and treats address(0) as InvalidSignature (lines 153-155), reverting "ECDSA: invalid signature" (line 27). Under EIP-8151 ecrecover returns nothing for an account with real code, so a widgetFeeSigner account with real code makes both swap functions revert until replaced. setWidgetFeeSigner (NativeRouter.sol lines 189-196) is onlyOwner (OwnableUpgradeable.sol line 56) and writes widgetFeeSigner (line 194). At the block widgetFeeSigner() is 0xB863aD417c08A4aB95220C9d1833Eac7a9B50592 (no code, nonce 0) and owner() is 0x3765a689117961ac38a7257234c59dac55d29e72 (no code, nonce 13).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the implementation runtime code has neither 0x1626ba7e nor the 0x630b135d3f60e11b shifted form, and verifyWidgetFeeSignature compares ECDSAUpgradeable.recover directly with the stored signer.
- Ruled out: Unused implementation: this is the 680-byte ERC-1967 proxy, not the implementation; its state is initialized (owner, widgetFeeSigner, factory and WETH9 non-zero at the block).
- Ruled out: Direct path: exactInputSingle and exactInput both require verifyWidgetFeeSignature; swapCallback is the pool callback and Multicall delegates back to the same functions.
- Ruled out: Rechecked later: the widget-fee signature is checked in the same call that performs the swap, not a signature another party already acted on.
- Ruled out: Fixed gas: no gas limit is fixed in the code and the dossier lists no replay for this address.
- Ruled out: Key state: widgetFeeSigner is set to 0xB863aD417c08A4aB95220C9d1833Eac7a9B50592, an account with no code and nonce 0 at the block (a key that has never sent a transaction is presumed live), so the path is not closed today.
- Ruled out: Activity: the row records 0 transactions in 90 days and the dossier has no use data; the address is an initialized proxy with a live owner, so it is this address's own card and no dormancy claim is made on the card.
- Ruled out: Copies: the row records 2 addresses in the code family; their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
