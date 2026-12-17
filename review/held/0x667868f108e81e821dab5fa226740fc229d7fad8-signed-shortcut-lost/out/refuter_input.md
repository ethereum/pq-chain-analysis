# The author proposes: not-affected

This address is the verified DogFab factory. Its whole source is one function, newDog(address owner, address vat), which creates a Dog, gives owner the ward and removes itself; the Dog's constructor only stores the vat, sets live and the creator's ward. Nothing on this address recovers a signature: the contract has no other function, the dispatcher accepts only newDog's selector 0x12147c0f, a call with permit's selector or the ERC-1271 selector reverts, and the source has no ecrecover or signed-order path. Its transaction count is 2, its deployment and one Dog created through newDog. EIP-8151 changes nothing here because no function reads a recovered address.

# The author's checks, as run

- [ok] code: this address holds the verified DogFab code, 5,424 bytes of runtime code
    {"code": "0x667868f108e81e821dab5fa226740fc229d7fad8", "is": "contract", "bytes": 5424}
    found: contract, 5,424 bytes
- [ok] dogfab-source: the whole DogFab contract is one function that creates a Dog and sets its ward
    {"source": "0x667868f108e81e821dab5fa226740fc229d7fad8", "file": "lib/dss-deploy/src/DssDeploy.sol", "lines": [77, 83], "has": "contract DogFab { function newDog(address owner, address vat) public returns (Dog dog) { dog = new Dog(vat); dog.rely(owner); dog.deny(address(this)); } }"}
    found: lib/dss-deploy/src/DssDeploy.sol lines 77-83: contract DogFab { function newDog(address owner, address vat) public returns (Dog dog) { dog = new Dog(vat); dog.rely(ow
- [ok] newdog-selector: the dispatcher accepts newDog(address,address) and nothing else is in the source
    {"selector": "0x667868f108e81e821dab5fa226740fc229d7fad8", "fn": "newDog(address,address)"}
    found: 0x12147c0f present
- [ok] dog-constructor: creating a Dog only stores the vat, sets live and the creator's ward
    {"source": "0x667868f108e81e821dab5fa226740fc229d7fad8", "file": "src/dog.sol", "lines": [102, 107], "has": "constructor(address vat_) public { vat = VatLike(vat_); live = 1; wards[msg.sender] = 1; emit Rely(msg.sender); }"}
    found: src/dog.sol lines 102-107: constructor(address vat_) public { vat = VatLike(vat_); live = 1; wards[msg.sender] = 1; emit Rely(msg.sender); }
- [ok] permit-reverts: a call with permit's selector reverts: this contract has no permit entry point
    {"call": "0x667868f108e81e821dab5fa226740fc229d7fad8", "data": "0xd505accf", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] erc1271-reverts: a call with the ERC-1271 selector reverts: this contract has no signature check
    {"call": "0x667868f108e81e821dab5fa226740fc229d7fad8", "data": "0x1626ba7e", "reverts": true}
    found: reverted (eth_call: {'data': '0x', 'code': 3, 'message': 'execution reverted'})
- [ok] nonce: its transaction count is 2: its deployment and the one Dog it created
    {"nonce": "0x667868f108e81e821dab5fa226740fc229d7fad8", "is": 2}
    found: 2
