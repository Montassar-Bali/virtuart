<?php

namespace App\Controller\Supervisor;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Security\Http\Attribute\IsGranted;

#[Route('/supervisor')]
#[IsGranted('ROLE_SUPERVISOR')]
class DashboardController extends AbstractController
{
    #[Route('', name: 'app_supervisor_dashboard')]
    public function index(): Response
    {
        return $this->render('supervisor/dashboard.html.twig');
    }
}
