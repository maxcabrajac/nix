{ inputs, ... }: {
	aspects.base.users.max = inputs.import-tree ./_legacy;
}
