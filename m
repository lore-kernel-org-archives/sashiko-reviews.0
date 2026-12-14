Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270844;
	b=C50nAp+GBtfZf+e70DFojfeEVeczb+2kqf65AKKaCSxbGLi4hocKpMnQEQJC/fy3iNAv
	 qclIhCdVUaLc5Us4JcGMRDUXE86yGQDWKirX+Odmvf6B1+FbEM9yFFLWOSu8sTX7prHUq
	 MyIBCukYG98F+hp9BxHkegBi25GmmDl7kNS4hfjCnPTY64wr22P698c0lJNc/m/HQ6wt1
	 SqQal8SNP41L0BchBpl3cFmYkmO32YDlFet/JptKalM4U4nJy12i/bnCTj+PnmUJKsOu/
	 5pSvwhgY/pqwiM2HEODwbDE9Bz9htW1tx5vh6xkD2etyc0HgjMqfmyt/fBrY3tc9g4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270844;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=JR9XqIXdXPR52kCJO8ODxVSXZj/Dk2B8fRKELkitb1Y=;
	b=KfyI4efGkMkfazQVgQdO5ptLRUPCmCrkas1StaMJSyu3ZtN3OTbEjL4NzUJahlTA7LCv
	 JupNqaYHTpU7q0WqdnUNKg4XKIgPFLn3QS5N8OJTKvTmSZMDseV5Yi/glcwHDUWhHmLCx
	 nbK4Rz/01MVygX0NLPT7sGYfdpfgh98YQ5GMlmi1LG2Ic42Bhp0xNFj3MXEakK6JAnThQ
	 GME0pUZQEbizpjEn2kWE/H7/EtK3u/gSUF2sMDuKL1EwnlpSFmwRRh57kQkptc14uvJtQ
	 3AQC25d6Tpwwe+MZtS66U99iiNB1w9kGzXiUYGlXG2C/mgrncQJ56Fcu3mxl4QVVd+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTX0tojV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB92B606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 17:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTX0tojV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D121F01565
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 17:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270843;
	bh=JR9XqIXdXPR52kCJO8ODxVSXZj/Dk2B8fRKELkitb1Y=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=eTX0tojVdIduRo8hZXH7NcMdr7eZWXhXu0pwe5+UOuitjt6dvERHTWix+2S2J65l8
	 daHuwBHXFxvhYKuEwlBH8asau1CsuYP3Khtvp67SKcAsQ8nuIpJw0yYgZTSVtxuvvT
	 FyvNkonaPEbtGVT9/J7IgwkoZcjxulDcDYZVkij0X9E6JazXd26DTqDrPEuCnmoC9Y
	 tx4CZV/Zuu/c9FnLK+YFII+AAON4XAiu6tfGiNyS1St99hRf+fejCqds1UxfghyyVz
	 z3tSS+BV2b5zoiPbCnysiKSxeEtGk50kTCWEsz45p69AFAFRjRNABUvaeSwBOHhhiS
	 zuPpsz56lZKjw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id DC322780043;
	Mon, 14 Dec 2026 12:54:02 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 12:54:02 -0500
X-ME-Sender: <xms:Oi0ga_YpzmDnv8o5-HbWT-QFgyyOpxo2ujBhhFV9L3-_fQnTA0aX0g>
    <xme:Oi0ga5O10U831prNtiajGgGx1A4qizL6YicO05UPihkaCglMedr4-06KTeS2dI9dE
    hPUlSkYhXM-UGi23VnelSJfwIDsdrFaO_Jq0bkeyhBSnOLz2ps6Meaj>
X-ME-Proxy-Cause: dmFkZTGDmbUqGX7+/KhPnKcCscrF8WP2K7GcFNbh71Xrlk7sJzIrSVZNtQ2qmM8r73vaHF
    cEBTw+S+FlbHkCXuXRurI63m7OYnlzg275A1+Xyiy/E08dJhBcHSEPpF6C3dEGfqAJllPk
    k1jMMpjBEs5kCt3O/BHSbGQmbhgPbMLpYrag0daBJ6z7NXxAKvLc+NsW/kC/Z/FvS4d0YE
    vE8EX/8Mbzso3Yxwihk/hhd0hEHAmYYO5ilwDYV2EiqrM8NmEXm0rYj4+2/fvOUvkMfbEM
    33G7PbwYrqbdpvBIBL+RMLEtsmM67L5ziMEOZ5rY0xTiAnd8Kn/zmqDoLtnNdHiSMnefSQ
    GS2SWtQ3bfPf12V76Jrl1w4ml8Sm6plXI7aKKCsw2n0Cno7KuRGV74g5/EsZDrMX7U2/s3
    ZCRygfGme2LEiSpSNo+5LQaz01U7to4DVk+LuDuQkxtrZGn6qasITL5gvgI7cEK4e3Sx/+
    9jJL/h/D45VbXAgLLOQcG8iPpARhMaF8la+Jb/t7Ww7FR8bJB7nMG9I8wOmcjsVzGhYWg2
    xJ2VrBVndbZdkQvHH4DyNK5Ehn2ut2Usc534SHkMKi/+PSy0fHbXpmkk+QorikvapLYK3l
    k55KyKMdhE/U+niyBZh879OwGQ7QOGAPANn8rE9NtDU59bu4F37enRMfsNVQ
X-ME-Proxy: <xmx:Oi0ga7v1dp7LtNbM3hkvprqcp0AUASJ9Ms01yBqxDC8T2mrNQiXpcA>
    <xmx:Oi0gawyOaKnvUjibCgjiu91kh5akGylinkAYkcqEOKc-Jd-psMvzOw>
    <xmx:Oi0ga971x0e-k-Sx5boQ4nxc9lox2wBroVd_K815aegbr-AkIDwXTw>
    <xmx:Oi0gayUbgxVtgX1Z8QwqaOn3ANKA-oemVKwBJY1iqCbdHwbq80diJA>
    <xmx:Oi0gax3Vz0OkksXnCzF8w4rt5w4brJD1amcaTweXaPc7QkqJY3Wf5sf1>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 7A764F6008B; Mon, 14 Dec 2026 12:54:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ADLMOyl7ugJR
Date: Mon, 14 Dec 2026 12:53:42 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-xfs@vger.kernel.org
Message-Id: <1797260338.1.12970.0@kernel.org>
In-Reply-To: <sashiko-outbox-268731@kernel.org>
References: <20261214091555.2643-1-mason@kernel.org>
 <sashiko-outbox-268731@kernel.org>
Subject: Re: [PATCH] iomap: don't report -EINTR from direct I/O to fserror
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 9:39 AM, sashiko-bot@kernel.org wrote:
>>  	case -EAGAIN:
>> +	case -EINTR:
>>  	case -ENOTBLK:

[ ... ]

> Can filtering -EINTR here hide real block-layer errors from already-submitted
> bios?

[ ... ]

> Because iomap_dio_set_error() uses cmpxchg(&dio->error, 0, ret), a later
> storage error in iomap_dio_bio_end_io() (such as -EIO) is discarded, leaving
> dio->error set to -EINTR.

Yeah, but that -EIO is already lost today.  Without the patch there is
an event, but it says EINTR, and it looks the same whether or not the
disk failed.

With the patch there's no event in that case, which is also what happens
after an -EAGAIN today.  The I/O still fails, and a disk error that comes
in before the -EINTR is still reported.

-chris
