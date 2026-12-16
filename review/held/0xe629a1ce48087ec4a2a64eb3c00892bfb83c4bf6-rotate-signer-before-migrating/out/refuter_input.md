# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CH Beck NFT mint signers must rotate before their accounts take real code

Contract: TokenContract 0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6#code)

Why this severity: Signed mints stop if both signing keys move to real code; the owner can set a new admin key first.

What happens: This NFT mints a token to a caller who brings an ECDSA signature over the token id and caller. A config contract accepts the signature only if it recovers to the config's owner or its admin key. A signing key whose account takes real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Set a new admin key with setAdmin, or point the token to a new config, before a signing key's account takes real code.

Evidence:
- [mint](https://etherscan.io/address/0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6#code) recovers the signer with ECDSA and asks the config contract to validate it.

# Sentences of What happens

- what-1: This NFT mints a token to a caller who brings an ECDSA signature over the token id and caller.  (checks: recover)
- what-2: A config contract accepts the signature only if it recovers to the config's owner or its admin key.  (checks: validate, val-owner, val-admin, val-other, cfgslot, cmp)
- what-3: A signing key whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: recover)

# Other parts and their checks

- evidence-1: checks recover, validate
- justification: checks recover, validate, setadmin
- action: checks setadmin, setconfig, cfgowner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: mint recovers the signer with ECDSA
    {"source": "0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6", "file": "contracts/TokenContract.sol", "line": 23, "has": "address recoveredAddress = ECDSA.recover(generatedHash, signature);"}
    found: /contracts/TokenContract.sol lines 23-23: address recoveredAddress = ECDSA.recover(generatedHash, signature);
- [ok] validate: the recovered address must be accepted by the config contract
    {"source": "0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6", "file": "contracts/TokenContract.sol", "line": 24, "has": "validateRecoveredSignatureAddress(recoveredAddress)"}
    found: /contracts/TokenContract.sol lines 24-24: require(IConfigContract(_configContract).validateRecoveredSignatureAddress(recoveredAddress), "Signature invalid");
- [ok] setconfig: the token owner can replace the config contract
    {"source": "0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6", "file": "contracts/TokenContract.sol", "lines": [35, 37], "has": "function setConfigContract(address configContract) external onlyOwner"}
    found: /contracts/TokenContract.sol lines 35-37: function setConfigContract(address configContract) external onlyOwner { _configContract = configContract; }
- [ok] cfgslot: the token's config contract is 0x6ea2fa1d
    {"storage": "0xe629a1ce48087ec4a2a64eb3c00892bfb83c4bf6", "slot": "0x7", "is": "0x0000000000000000000000006ea2fa1df5eed83a5117e7ec0d892018022aa61d"}
    found: 0x0000000000000000000000006ea2fa1df5eed83a5117e7ec0d892018022aa61d
- [ok] cmp: the config's check compares the address with slot 0, else with slot 1
    {"bytecode": "0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d", "has": "8273ffffffffffffffffffffffffffffffffffffffff16148061043b5750600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff"}
    found: present in 4,835 bytes
- [ok] val-owner: the config owner's signature is accepted
    {"call": "0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d", "fn": "validateRecoveredSignatureAddress(address)(bool)", "args": ["0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df"], "is": true}
    found: True
- [ok] val-admin: the admin key's signature is accepted
    {"call": "0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d", "fn": "validateRecoveredSignatureAddress(address)(bool)", "args": ["0xae65da767edb4e3a9bd4921d3e8bcd8762db5b15"], "is": true}
    found: True
- [ok] val-other: another address is refused
    {"call": "0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d", "fn": "validateRecoveredSignatureAddress(address)(bool)", "args": ["0x0000000000000000000000000000000000000001"], "is": false}
    found: False
- [ok] cfgowner: the config's owner is 0xed9a2c62, also the token's owner
    {"call": "0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d", "fn": "owner()(address)", "is": "0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df"}
    found: 0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df
- [ok] setadmin: the config owner can set a new admin key (setAdmin does not revert from it)
    {"call": "0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d", "data": "0x704b6c020000000000000000000000000000000000000000000000000000000000000001", "from": "0xed9a2c6272c05e4a9ecea1c21d93b1d960d0d1df", "is": "0x"}
    found: 0x
- [ok] setadmin-guard: setAdmin is owner-only
    {"call": "0x6ea2fa1df5eed83a5117e7ec0d892018022aa61d", "data": "0x704b6c020000000000000000000000000000000000000000000000000000000000000001", "from": "0xae65da767edb4e3a9bd4921d3e8bcd8762db5b15", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
