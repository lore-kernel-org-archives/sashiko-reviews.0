Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648102;
	b=45lN2riK/H96USMEKH/rQyVcuRjrsTtIIVcqVNK30RlA4ukkpzdSOij+CcVDCxQ/IPI9
	 iQyoTJKEBEeNzX0tGPXMnDn1L8U3lcY6FC0v/BpZZ2683yNEwZAQ+Eu57IEehdy/UGU4u
	 3XQ5LG/8yyyicjM2KA/9AiT6FvvivcewOFCbj8EyHQaaejMWCNjmUiu6JQKGzLPWzp0jh
	 1ddp42wHEuPA49925MMIFGiDtIjn/HD6he8dXP4N1dUs7vbK7wU4aAaytFB5G/50Ob1X4
	 HbhVpsEE61NXsjd0jpDT8DMkqCxyBqyfiWMWBoAsw+Y6wYf6EtmaokNnoPGpZxbi4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648102;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kRVcTTPsMnO1TYt3OzJJXDSPL7tk7Jies9z3Ti3kews=;
	b=XQjsdpynsk8vfJZ1vjlaKGIEoBhjTSuQbJwDgRiQf7/tPO4LTU4daoXf78m4iwggbvYt
	 n/cuuDRDK0xYTiiboF6sQ88ogQ8gS25AV8Nh4BPTg2Kf8CN8c6TRHnjMMyD+/I1HACEnQ
	 x4CaJd5ppbNcwAINwesEMqgGgJJj5f+Hos/gzidGEeyikiljIsFXJMrLSokfx8s8gwal6
	 3kcsdNC02GAceJUFdJpEqkGgX43AlsSEG44A7SEu8DvLD76zVnPkZm7GOonPsr84mVF6c
	 zqCUc85XEqg7HKbmC50ci4XObSJrlLKJ/PvCgMMws0w9oFRDuND2gP7PzTec5igQ5DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADdChsUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57951606A31D;
	Mon,  7 Dec 2026 12:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADdChsUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2C0A1F00A10;
	Mon,  7 Dec 2026 12:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648102;
	bh=kRVcTTPsMnO1TYt3OzJJXDSPL7tk7Jies9z3Ti3kews=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ADdChsUqiTTPWg24x/v4cAL5ka44SIHvIX7heA0BeOdmUATzs6YjFu2gbGDWdvF5t
	 oxnKUumulIRzlwsjKvo0HsoPa+W4SOyH6p5SzvcjLeviauJEj8kY0jbgcWwu7JG9pZ
	 M2C68O7Avd2jkhf6V1whi5lOdmyRm5yqQVhl1OliIKq0OhprLM47x4KNWpsGTK3ExG
	 FHmbEd2lsGh09FXGSG6NaxNLzLJyV9CLz6N2BbFwkqzi5SgLd78XPEvVqLd3ThFaZS
	 v8E44QtjdMWYREFPELojzaMlTfrAC6PbThz19Bi50Z29ns0whuEyDj7jNATrRJ1DAK
	 ATKTx7Ge/efZw==
Date: Mon, 7 Dec 2026 06:55:00 -0600
From: Rob Herring <robh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Binbin Zhou <zhoubinbin@loongson.cn>, devicetree@vger.kernel.org,
	conor+dt@kernel.org
Subject: Re: [PATCH v10 6/7] dt-bindings: thermal: loongson,ls2k-thermal: Add
 compatible for Loongson-2K0300
Message-ID: <20261207125500.GA3237704-robh@kernel.org>
References: <cover.1796630519.git.zhoubinbin@loongson.cn>
 <2bcffb888b90074b7202115a3aa078216f1388de.1796630519.git.zhoubinbin@loongson.cn>
 <sashiko-outbox-253561@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-253561@kernel.org>

On Mon, Dec 07, 2026 at 08:25:44AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] dt-bindings: thermal: loongson,ls2k-thermal: 3-space indent in
>   example
> - [Low] dt-bindings: thermal: loongson,ls2k-thermal: wrong property
>   order in example
> --

Please fix these.

Rob
