import CommissionJobsPage, { commissionMetadata } from '@/components/CommissionJobsPage';

export const revalidate = 60;
export const generateMetadata = () => commissionMetadata('nts');

export default function Page() {
  return <CommissionJobsPage id="nts" />;
}
