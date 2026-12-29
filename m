Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571781;
	b=XaH1rkKrUc/a3gK3n4xgpQcYpQ7oVgOV73Z2H8KPGxQqhas8eRe4cupSorTOYb6Mvhxv
	 nbJjD1GNCzJVNFJnwmteCzyBvdjQzgCJqeqG+RDxtx+DfcFomc95vJ5Gwl5TzkUaGubX/
	 r2frcKYJWtaUPVQTXpPSyDJZe6QDrwDV+m1kqZ1GITmkQIfTIEAB8DqK4RWtRLidVenS4
	 6JNimw58kDBcS/3vIGYonDZMVkng4uoj0GKLTlq1DVbi7j+XZRrehdt3qTXGAlCOld1Nn
	 sW1AHGJcaVXtSdyEBK0fIXt+XFlr6mJApb6YOKzpiswnj04+64Mx2igGpIVucj58Fmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=s4rypVS2vpYicXbWnwTCswbH9RzzHip4tW0VIhLJFb0=;
	b=QyaFu8zd4i2JAPY1YYFTRny+BfEqazFlshvlT5dRlWKqfPYY+RUBQZOnUWzzdsQxbFjc
	 NErmdgSe/+nHqbgrjyUl/C1no+MauJZvHhjV4uQ3CfTikaJ7ZOl13kRV916OTcijUstbQ
	 LiYNgBnyuv+/LRUkMLVaTDvkPp2BiWpeZAWqwH/rrYF4NRd/SVoIUGhOKCHPiyIcTYKjm
	 6snINnJtaNr5EkanJQ2xsinCiTruySU8pVj96VrHRQRkfz+Vb0w77Ppoo9HE0nFHWe9Za
	 6jO8Gg+Kwp2HXhsHSeBcejHDuQyBAloU2opQzG1hMXWmXi3AWZzOOLndoJAiov25h4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GKLUhWuw;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87E1606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 19:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GKLUhWuw
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso12855343c88.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 11:16:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798571780; x=1799176580; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4rypVS2vpYicXbWnwTCswbH9RzzHip4tW0VIhLJFb0=;
        b=GKLUhWuwCRPHbQ6ECPgylBWG/ItbObwlU1z1IYMrJHy4l7zrzSWs0TVypfe9+NQTjA
         W/wMz091Sp8O5qfk2ZcYHXmJGa3bn3ICOpQEPwHQm7H8Jjq/hfsVHzmi00Zb/jYlnXrl
         tz/ZsFg+Blm9AVR7LJ5+2dGzDfIvrI+iSEL34Z6OHCW5FoTdZ1ecwzmCCi5rw1atDDhl
         cbxB9B3ijzpH/+dncynjwbErQxBVQFz1oSm133VfkoQjEOs6DkmtTau/Urld4XaVTDdf
         xtJb26vMIfRB/NqXSzAivUNx0hafmkka5KmsxouGyqfEV7Xa+9ma0ZUd5S/VVMeE4IFF
         2ULw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571780; x=1799176580;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4rypVS2vpYicXbWnwTCswbH9RzzHip4tW0VIhLJFb0=;
        b=EPZIZLVV72t/3+qPJKSGsk0/ibcOI1UFXZjd+ZwTRTTAqrdJ0wpZuUwNcvsS20XDt8
         s37s4GjRXa+NFEYnwSbFswFzAkaSTQCALunU2IcfaOOShrAfi9QtpdMnHV8rkchLWERG
         LhkyMpIf88ZT6aNHQFbdeiKuELG8xksEy9hA9g7cVp5AmJk1DARy51e588OjN/K9jC+K
         06f3LyF1ZRjBm1x+24caHEbk08K4RfAg+fksWoc+sBqQ40v2qrwFOcbw5MLVT+lTAoU/
         I/6s0owMa2T3o70H+6vjhR8tbTOk9bIG3/aFAyPwcqzmSD7dMxyjMwDPe1LmX0faxVn+
         Ra2w==
X-Gm-Message-State: AB4q+uG0HL33eMKOARZyb9Egzko9+JiZZd+X9i7j+Tqdmnl7/EG2rHFy
	7WHQ9+B0ycN6GzAU8kj0msFBuRZnEa9FLQPSy6PZx03PbNTPB5jvhmR2yVtwz/1tPi8=
X-Gm-Gg: AZFdTZenxnF2DqohiqKbEJXN8mfQpjx1JT0/dK7kNHvPHmXHhRGaQcSahKLU/r+NKj2
	Nstr2S57ZjNEaKP0RmB62W/ALT5jmizSNlfC+xyPXLmePXq9aJ9iw5cmRk/xqdDJNNxwFQP2kXu
	lKB/QxkmOaQFWXdkJ34MHNdC2uRLi4WFxCdgSM54xSWMTdDRn8yvnMkmbAw++OHlheObN4NlwcQ
	iE0cTM6+mQjj5avJPSbNtfciwYLDXJhtyK+pJhsWfr1qbmq5d/NnxDE4X1JzGZ4YFOfj0oDXX9g
	Qsw1n18h9hq/PdxEODEQ9T+0L+v6ef+iyDmAC6WCqcoNJ8BDgSA1IyD83G/BpByYbXuoTXXJEaE
	1WUFkUjiFC6l8uRVCDsicKmIpnlgNGIrIzjdoX8p80JUa/5A1udfv5Bt+4Kq0FcRYg6l67j3jqo
	L5JrJOADaY0SNxaZdz90vlRxrAO8dSoehMMS2Ewij2ZPPUhyDh/Bl7vshsVoqr5nye50vt/fWt1
	zoO2sC/+rx27xc4ZDgQXoKHUbhKJ4GicEtpd9wpAEUhd2LxccSwEuCygQqpp8oYVsV19pbAqZu7
	YfI2ufYQ/YG2TksU3z0aKRJdk7v5YnfjJvLXVM5+HqalSGFJz6uR504nnMA+rcBKCoaGEbA=
X-Received: by 2002:a05:7023:c9d6:10b0:1b5:3616:5961 with SMTP id a92af1059eb24-1c9b28bb813mr24186932c88.4.1798571779474;
        Tue, 29 Dec 2026 11:16:19 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm99722411c88.10.2026.12.29.11.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:16:19 -0800 (PST)
Date: Tue, 29 Dec 2026 11:16:18 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Soumyadip Saha <soumyadipsaha1990@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-nvme@lists.infradead.org,
	kbusch@kernel.org, axboe@kernel.dk, hch@lst.de, sagi@grimberg.me,
	nareshgottumukkala83@gmail.com, paul.ely@broadcom.com,
	hare@kernel.org, shuangpeng.kernel@gmail.com
Subject: Re: [PATCH v2] nvme-fc: fix use-after-free of the controller in
 nvme_fc_fcpio_done()
Message-ID: <20261229191618.GB1108563-mkhalfella@purestorage.com>
References: <20261226191451.45645-1-soumyadipsaha1990@gmail.com>
 <sashiko-outbox-289205@kernel.org>
 <CAF+NdqFAZxdg6VZ3Fk_1uMLynunj20uAUDiUr6Yc9VKJtgRQMQ@mail.gmail.com>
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
In-Reply-To: <CAF+NdqFAZxdg6VZ3Fk_1uMLynunj20uAUDiUr6Yc9VKJtgRQMQ@mail.gmail.com>

On Tue 2026-12-29 16:58:55 +0530, Soumyadip Saha wrote:
> > Should nvme-fc acquire nvme-core's internal ctrl->ctrl.lock directly and
> > hold it across queue_work()?
> 
> It is correct as it is, but I agree that it is not nice: today only
> nvme_change_ctrl_state() takes this lock.
> 
> I used it because the state check and queue_work() must be atomic with
> the change to DELETING. Otherwise ioerr_work could be queued after
> nvme_fc_delete_ctrl() has cancelled it.
> 
> A flag in struct nvme_fc_ctrl would also work. The delete path would set
> it under the nvme-fc ctrl->lock before cancel_work_sync(), and
> nvme_fc_fcpio_done() would check it and queue the work under the same
> lock.

I think what is missing here is a clean way to drain the LLDD. nvme-fc
counts the ops it aborts using ctrl->iocnt, but nothing waits for the
ones that are already in nvme_fc_fcpio_done() when the teardown starts.
IMO, a cleaner solution is something like ib_drain_qp() for LLDDs, which
returns only after done() has returned for all outstanding ops. Then
ctrl->iocnt can be removed, and cancelling ioerr_work after the drain is
enough because nvme_fc_fcpio_done() can not queue it again.

That needs changes in all LLDDs, so it is not for this patch. I was
planning to look at this next after CCR work, feel free to work on it if
you agree with the idea.
